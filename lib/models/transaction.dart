class Transaction {
  final int id;
  final String transactionType;
  final String transactionTypeDisplay;
  final int amount;
  final String description;
  final String createdAt;

  Transaction({
    required this.id,
    required this.transactionType,
    required this.transactionTypeDisplay,
    required this.amount,
    required this.description,
    required this.createdAt,
  });

  bool get isPositive => amount > 0;
  bool get isNegative => amount < 0;

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] as int,
      transactionType: json['transaction_type'] as String,
      transactionTypeDisplay:
          json['transaction_type_display'] as String? ?? '',
      amount: json['amount'] as int,
      description: json['description'] as String? ?? '',
      createdAt: json['created_at'] as String,
    );
  }
}

