class Deposit {
  final int id;
  final int amount;
  final int termMonths;
  final String interestRate;
  final String status;
  final String statusDisplay;
  final int profit;
  final int daysLeft;
  final String createdAt;
  final String? closedAt;

  Deposit({
    required this.id,
    required this.amount,
    required this.termMonths,
    required this.interestRate,
    required this.status,
    required this.statusDisplay,
    required this.profit,
    required this.daysLeft,
    required this.createdAt,
    this.closedAt,
  });

  bool get isActive => status == 'active';
  bool get isClosed => status == 'closed';
  
  int get totalAmount => amount + profit;

  factory Deposit.fromJson(Map<String, dynamic> json) {
    return Deposit(
      id: json['id'] as int,
      amount: json['amount'] as int,
      termMonths: json['term_months'] as int,
      interestRate: json['interest_rate'] as String,
      status: json['status'] as String,
      statusDisplay: json['status_display'] as String? ?? '',
      profit: json['profit'] as int? ?? 0,
      daysLeft: json['days_left'] as int? ?? 0,
      createdAt: json['created_at'] as String,
      closedAt: json['closed_at'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'amount': amount,
      'term_months': termMonths,
      'interest_rate': interestRate,
      'status': status,
      'status_display': statusDisplay,
      'profit': profit,
      'days_left': daysLeft,
      'created_at': createdAt,
      'closed_at': closedAt,
    };
  }
}

