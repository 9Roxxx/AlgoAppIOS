class AIMessage {
  final int? id;
  final String role; // 'user' or 'assistant'
  final String content;
  final String timestamp;

  AIMessage({
    this.id,
    required this.role,
    required this.content,
    required this.timestamp,
  });

  bool get isUser => role == 'user';
  bool get isAssistant => role == 'assistant';

  factory AIMessage.fromJson(Map<String, dynamic> json) {
    return AIMessage(
      id: json['id'] is int ? json['id'] as int : null,
      role: json['role'] as String,
      content: json['content'] as String,
      timestamp: json['timestamp'] as String,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'role': role,
      'content': content,
      'timestamp': timestamp,
    };
  }
}

class AISubscription {
  final int id;
  final bool isActive;
  final String expiresAt;
  final String createdAt;

  AISubscription({
    required this.id,
    required this.isActive,
    required this.expiresAt,
    required this.createdAt,
  });

  factory AISubscription.fromJson(Map<String, dynamic> json) {
    return AISubscription(
      id: json['id'] as int,
      isActive: json['is_active'] as bool,
      expiresAt: json['expires_at'] as String,
      createdAt: json['created_at'] as String,
    );
  }
}

