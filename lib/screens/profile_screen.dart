import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:go_router/go_router.dart';
import '../providers/auth_provider.dart';
import '../providers/profile_provider.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<ProfileProvider>().loadProfile();
    });
  }

  Future<void> _handleLogout() async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Выход'),
        content: const Text('Вы уверены, что хотите выйти?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text('Отмена'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text('Выйти'),
          ),
        ],
      ),
    );

    if (confirmed == true && mounted) {
      await context.read<AuthProvider>().logout();
    }
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = context.watch<AuthProvider>();
    final profileProvider = context.watch<ProfileProvider>();
    final user = authProvider.user ?? profileProvider.user;
    final profile = authProvider.profile ?? profileProvider.profile;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Профиль'),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Выйти',
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () => profileProvider.loadProfile(),
        child: profileProvider.isLoading && profile == null
            ? const Center(child: CircularProgressIndicator())
            : ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  // Аватар и имя
                  Center(
                    child: Column(
                      children: [
                        CircleAvatar(
                          radius: 60,
                          backgroundColor:
                              Theme.of(context).colorScheme.primaryContainer,
                          backgroundImage: profile?.avatarUrl != null
                              ? NetworkImage(profile!.avatarUrl!)
                              : null,
                          child: profile?.avatarUrl == null
                              ? Text(
                                  user?.firstName.substring(0, 1).toUpperCase() ??
                                      'U',
                                  style: const TextStyle(fontSize: 40),
                                )
                              : null,
                        ),
                        const SizedBox(height: 16),
                        Text(
                          user?.fullName ?? 'Пользователь',
                          style:
                              Theme.of(context).textTheme.headlineSmall?.copyWith(
                                    fontWeight: FontWeight.bold,
                                  ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '@${user?.username ?? ''}',
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 16,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 32),

                  // Баланс
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        children: [
                          Icon(
                            Icons.account_balance_wallet,
                            color: Theme.of(context).colorScheme.primary,
                            size: 40,
                          ),
                          const SizedBox(width: 16),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Баланс',
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                              ),
                              Text(
                                '${profile?.balance ?? 0} AC',
                                style: Theme.of(context)
                                    .textTheme
                                    .headlineSmall
                                    ?.copyWith(
                                      fontWeight: FontWeight.bold,
                                    ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Информация
                  Card(
                    child: Column(
                      children: [
                        _InfoTile(
                          icon: Icons.email,
                          label: 'Email',
                          value: user?.email ?? 'Не указан',
                        ),
                        if (profile?.groupName != null) ...[
                          const Divider(height: 1),
                          _InfoTile(
                            icon: Icons.group,
                            label: 'Группа',
                            value: profile!.groupName!,
                          ),
                        ],
                        if (profile?.phone != null) ...[
                          const Divider(height: 1),
                          _InfoTile(
                            icon: Icons.phone,
                            label: 'Телефон',
                            value: profile!.phone!,
                          ),
                        ],
                        const Divider(height: 1),
                        _InfoTile(
                          icon: Icons.badge,
                          label: 'Роль',
                          value: user?.isStudent == true
                              ? 'Ученик'
                              : user?.isTeacher == true
                                  ? 'Учитель'
                                  : 'Пользователь',
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Действия
                  Card(
                    child: Column(
                      children: [
                        ListTile(
                          leading: const Icon(Icons.receipt_long),
                          title: const Text('История транзакций'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/transactions'),
                        ),
                        const Divider(height: 1),
                        ListTile(
                          leading: const Icon(Icons.leaderboard),
                          title: const Text('Таблица лидеров'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => context.push('/leaderboard'),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 24),

                  // Кнопка выхода
                  OutlinedButton.icon(
                    onPressed: _handleLogout,
                    icon: const Icon(Icons.logout),
                    label: const Text('Выйти из аккаунта'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: Colors.red,
                      side: const BorderSide(color: Colors.red),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;

  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icon),
      title: Text(label),
      subtitle: Text(value),
    );
  }
}

