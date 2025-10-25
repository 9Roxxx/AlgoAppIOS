class Profile {
  final int balance;
  final String? dateOfBirth;
  final String? phone;
  final String? avatarUrl;
  final String? groupName;
  final String role;
  final String createdAt;

  Profile({
    required this.balance,
    this.dateOfBirth,
    this.phone,
    this.avatarUrl,
    this.groupName,
    required this.role,
    required this.createdAt,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      balance: json['balance'] as int,
      dateOfBirth: json['date_of_birth'] as String?,
      phone: json['phone'] as String?,
      avatarUrl: json['avatar_url'] as String?,
      groupName: json['group_name'] as String?,
      role: json['role'] as String? ?? 'student',
      createdAt: json['created_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'balance': balance,
      'date_of_birth': dateOfBirth,
      'phone': phone,
      'avatar_url': avatarUrl,
      'group_name': groupName,
      'role': role,
      'created_at': createdAt,
    };
  }
}

