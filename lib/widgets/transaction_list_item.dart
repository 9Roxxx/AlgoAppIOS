import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/transaction.dart';

class TransactionListItem extends StatelessWidget {
  final Transaction transaction;

  const TransactionListItem({
    super.key,
    required this.transaction,
  });

  IconData _getIcon() {
    switch (transaction.transactionType) {
      case 'award':
        return Icons.stars;
      case 'purchase':
        return Icons.shopping_bag;
      case 'deposit_open':
        return Icons.account_balance;
      case 'deposit_close':
        return Icons.account_balance_wallet;
      default:
        return Icons.swap_horiz;
    }
  }

  Color _getColor() {
    return transaction.isPositive ? Colors.green : Colors.red;
  }

  String _formatDate(String dateString) {
    try {
      final date = DateTime.parse(dateString);
      final now = DateTime.now();
      final difference = now.difference(date);

      if (difference.inDays == 0) {
        return 'Сегодня, ${DateFormat('HH:mm').format(date)}';
      } else if (difference.inDays == 1) {
        return 'Вчера, ${DateFormat('HH:mm').format(date)}';
      } else {
        return DateFormat('dd.MM.yyyy HH:mm').format(date);
      }
    } catch (e) {
      return dateString;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getColor().withOpacity(0.1),
          child: Icon(
            _getIcon(),
            color: _getColor(),
          ),
        ),
        title: Text(
          transaction.description,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(_formatDate(transaction.createdAt)),
        trailing: Text(
          '${transaction.isPositive ? '+' : ''}${transaction.amount} AC',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: _getColor(),
          ),
        ),
      ),
    );
  }
}

