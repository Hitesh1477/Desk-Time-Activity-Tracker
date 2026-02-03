enum ActivityCategory { idle, active, unknown }

class ActivityLog {
  final String id;
  final String userId;
  final String userName;
  final String app;
  final DateTime startTime;
  final DateTime endTime;
  final int durationSeconds; // Duration in seconds
  final ActivityCategory category;
  final bool isValid; // Valid or Invalid activity

  ActivityLog({
    required this.id,
    required this.userId,
    required this.userName,
    required this.app,
    required this.startTime,
    required this.endTime,
    required this.durationSeconds,
    required this.category,
    required this.isValid,
  });

  factory ActivityLog.fromJson(Map<String, dynamic> json) {
    return ActivityLog(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      app: json['app'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      durationSeconds: json['durationSeconds'],
      category: ActivityCategory.values.firstWhere(
        (e) => e.toString().split('.').last == json['category'],
        orElse: () => ActivityCategory.unknown,
      ),
      isValid: json['isValid'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'app': app,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'durationSeconds': durationSeconds,
      'category': category.toString().split('.').last,
      'isValid': isValid,
    };
  }
}
