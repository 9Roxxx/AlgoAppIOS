import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../services/api_service.dart';

class LeaderboardScreen extends StatefulWidget {
  const LeaderboardScreen({super.key});

  @override
  State<LeaderboardScreen> createState() => _LeaderboardScreenState();
}

class _LeaderboardScreenState extends State<LeaderboardScreen> {
  List<LeaderboardItem> _leaderboard = [];
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _loadLeaderboard();
  }

  Future<void> _loadLeaderboard() async {
    setState(() => _isLoading = true);

    try {
      final apiService = context.read<ApiService>();
      final leaderboard = await apiService.getLeaderboard();
      
      if (mounted) {
        setState(() {
          _leaderboard = leaderboard;
          _isLoading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Ошибка загрузки: ${e.toString()}'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Таблица лидеров'),
      ),
      body: RefreshIndicator(
        onRefresh: _loadLeaderboard,
        child: _isLoading && _leaderboard.isEmpty
            ? const Center(child: CircularProgressIndicator())
            : _leaderboard.isEmpty
                ? const Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(Icons.emoji_events,
                            size: 64, color: Colors.grey),
                        SizedBox(height: 16),
                        Text(
                          'Нет данных',
                          style: TextStyle(fontSize: 18, color: Colors.grey),
                        ),
                      ],
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: _leaderboard.length,
                    itemBuilder: (context, index) {
                      final item = _leaderboard[index];
                      return _LeaderboardCard(
                        item: item,
                        index: index,
                      );
                    },
                  ),
      ),
    );
  }
}

class _LeaderboardCard extends StatelessWidget {
  final LeaderboardItem item;
  final int index;

  const _LeaderboardCard({
    required this.item,
    required this.index,
  });

  Widget _buildMedal() {
    if (item.rank == 1) {
      return const Text('🥇', style: TextStyle(fontSize: 32));
    } else if (item.rank == 2) {
      return const Text('🥈', style: TextStyle(fontSize: 32));
    } else if (item.rank == 3) {
      return const Text('🥉', style: TextStyle(fontSize: 32));
    } else {
      return Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.grey[300],
          shape: BoxShape.circle,
        ),
        child: Center(
          child: Text(
            '${item.rank}',
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: item.isCurrentUser ? 4 : 1,
      color: item.isCurrentUser
          ? Theme.of(context).colorScheme.primaryContainer
          : null,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: _buildMedal(),
        title: Text(
          item.fullName,
          style: TextStyle(
            fontWeight: item.isCurrentUser ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        subtitle: Text('@${item.username}'),
        trailing: Text(
          '${item.balance} AC',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
        ),
      ),
    );
  }
}

