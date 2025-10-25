import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/deposit.dart';

class DepositCard extends StatelessWidget {
  final Deposit deposit;
  final VoidCallback? onClose;

  const DepositCard({
    super.key,
    required this.deposit,
    this.onClose,
  });

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      return DateFormat('dd.MM.yyyy').format(date);
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isActive = deposit.isActive;
    final progressPercent = deposit.daysLeft > 0
        ? 1 - (deposit.daysLeft / (deposit.termMonths * 30))
        : 1.0;

    return Card(
      elevation: isActive ? 4 : 1,
      margin: const EdgeInsets.only(bottom: 16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Заголовок
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      isActive ? Icons.account_balance : Icons.check_circle,
                      color: isActive ? Colors.blue : Colors.green,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Text(
                      isActive ? 'Активный вклад' : 'Закрытый вклад',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: isActive
                        ? Colors.green.withOpacity(0.1)
                        : Colors.grey.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Text(
                    deposit.statusDisplay,
                    style: TextStyle(
                      color: isActive ? Colors.green : Colors.grey,
                      fontWeight: FontWeight.bold,
                      fontSize: 12,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Суммы
            Row(
              children: [
                Expanded(
                  child: _InfoColumn(
                    label: 'Вложено',
                    value: '${deposit.amount} AC',
                    valueColor: Colors.grey[700],
                  ),
                ),
                Expanded(
                  child: _InfoColumn(
                    label: 'Прибыль',
                    value: '+${deposit.profit} AC',
                    valueColor: Colors.green,
                  ),
                ),
                Expanded(
                  child: _InfoColumn(
                    label: 'Итого',
                    value: '${deposit.totalAmount} AC',
                    valueColor: Theme.of(context).colorScheme.primary,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 16),

            // Детали
            Row(
              children: [
                Expanded(
                  child: _DetailItem(
                    icon: Icons.calendar_month,
                    label: 'Срок',
                    value: '${deposit.termMonths} мес.',
                  ),
                ),
                Expanded(
                  child: _DetailItem(
                    icon: Icons.percent,
                    label: 'Ставка',
                    value: '${deposit.interestRate}%',
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            // Прогресс
            if (isActive) ...[
              const SizedBox(height: 8),
              Row(
                children: [
                  Expanded(
                    child: LinearProgressIndicator(
                      value: progressPercent,
                      backgroundColor: Colors.grey[200],
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '${deposit.daysLeft} дн.',
                    style: TextStyle(
                      color: Colors.grey[600],
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ],

            const SizedBox(height: 12),

            // Даты
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Создан: ${_formatDate(deposit.createdAt)}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                  ),
                ),
                if (deposit.closedAt != null)
                  Text(
                    'Закрыт: ${_formatDate(deposit.closedAt!)}',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                  ),
              ],
            ),

            // Кнопка закрытия
            if (isActive && onClose != null) ...[
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton.icon(
                  onPressed: onClose,
                  icon: const Icon(Icons.close),
                  label: const Text('Закрыть вклад'),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class _InfoColumn extends StatelessWidget {
  final String label;
  final String value;
  final Color? valueColor;

  const _InfoColumn({
    required this.label,
    required this.value,
    this.valueColor,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: valueColor,
          ),
        ),
      ],
    );
  }
}

class _DetailItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _DetailItem({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 16, color: Colors.grey[600]),
        const SizedBox(width: 6),
        Text(
          label,
          style: TextStyle(
            fontSize: 12,
            color: Colors.grey[600],
          ),
        ),
        const SizedBox(width: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}

