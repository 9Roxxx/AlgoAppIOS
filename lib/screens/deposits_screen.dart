import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/deposit_provider.dart';
import '../providers/profile_provider.dart';
import '../widgets/deposit_card.dart';

class DepositsScreen extends StatefulWidget {
  const DepositsScreen({super.key});

  @override
  State<DepositsScreen> createState() => _DepositsScreenState();
}

class _DepositsScreenState extends State<DepositsScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DepositProvider>().loadDeposits();
    });
  }

  Future<void> _showCreateDialog() async {
    final depositProvider = context.read<DepositProvider>();
    final profileProvider = context.read<ProfileProvider>();
    
    int amount = 100;
    int termMonths = 3;

    await showDialog(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setState) {
          final profit = depositProvider.calculateProfit(amount, termMonths);
          final total = amount + profit;

          return AlertDialog(
            title: const Text('Создать вклад'),
            content: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ваш баланс: ${profileProvider.balance ?? 0} AC'),
                  const SizedBox(height: 16),
                  
                  // Сумма
                  Text('Сумма: $amount AC'),
                  Slider(
                    value: amount.toDouble(),
                    min: 10,
                    max: (profileProvider.balance ?? 100).toDouble(),
                    divisions: ((profileProvider.balance ?? 100) - 10) ~/ 10,
                    label: '$amount AC',
                    onChanged: (value) {
                      setState(() {
                        amount = value.round();
                      });
                    },
                  ),
                  
                  const SizedBox(height: 8),
                  
                  // Срок
                  Text('Срок: $termMonths мес.'),
                  Slider(
                    value: termMonths.toDouble(),
                    min: 1,
                    max: 12,
                    divisions: 11,
                    label: '$termMonths мес.',
                    onChanged: (value) {
                      setState(() {
                        termMonths = value.round();
                      });
                    },
                  ),
                  
                  const SizedBox(height: 16),
                  const Divider(),
                  const SizedBox(height: 8),
                  
                  // Расчет
                  Text('Ставка: 30% годовых',
                      style: Theme.of(context).textTheme.bodyMedium),
                  const SizedBox(height: 4),
                  Text('Прибыль: $profit AC',
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            color: Colors.green,
                          )),
                  Text('Итого получите: $total AC',
                      style: Theme.of(context).textTheme.titleLarge?.copyWith(
                            fontWeight: FontWeight.bold,
                          )),
                ],
              ),
            ),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('Отмена'),
              ),
              FilledButton(
                onPressed: () async {
                  Navigator.pop(context);
                  
                  final result = await depositProvider.createDeposit(
                    amount,
                    termMonths,
                  );

                  if (mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(result.message),
                        backgroundColor:
                            result.success ? Colors.green : Colors.red,
                      ),
                    );

                    if (result.success) {
                      profileProvider.loadBalance();
                    }
                  }
                },
                child: const Text('Создать'),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _handleCloseDeposit(int depositId) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Закрыть вклад?'),
        content: const Text(
          'Вы получите вложенную сумму + накопленную прибыль',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Закрыть'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      final depositProvider = context.read<DepositProvider>();
      final profileProvider = context.read<ProfileProvider>();
      
      final result = await depositProvider.closeDeposit(depositId);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(result.message),
            backgroundColor: result.success ? Colors.green : Colors.red,
          ),
        );

        if (result.success && result.newBalance != null) {
          profileProvider.updateBalance(result.newBalance!);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final depositProvider = context.watch<DepositProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Вклады'),
      ),
      body: RefreshIndicator(
        onRefresh: () => depositProvider.loadDeposits(),
        child: depositProvider.isLoading && depositProvider.deposits.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : depositProvider.deposits.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.account_balance_outlined,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'У вас пока нет вкладов',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Создайте первый вклад!',
                          style: TextStyle(fontSize: 14, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: depositProvider.deposits.length,
                    itemBuilder: (context, index) {
                      final deposit = depositProvider.deposits[index];
                      return DepositCard(
                        deposit: deposit,
                        onClose: deposit.isActive
                            ? () => _handleCloseDeposit(deposit.id)
                            : null,
                      );
                    },
                  ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showCreateDialog,
        icon: const Icon(Icons.add),
        label: const Text('Создать вклад'),
      ),
    );
  }
}

