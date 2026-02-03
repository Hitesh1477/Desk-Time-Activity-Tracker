class TrackingActivity {
  final String id;
  final String userId;
  final String userName;
  final String appName;
  final DateTime startTime;
  final DateTime endTime;
  final int durationInSeconds;
  final String category;

  TrackingActivity({
    required this.id,
    required this.userId,
    required this.userName,
    required this.appName,
    required this.startTime,
    required this.endTime,
    required this.durationInSeconds,
    required this.category,
  });

  factory TrackingActivity.fromJson(Map<String, dynamic> json) {
    return TrackingActivity(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      appName: json['appName'],
      startTime: DateTime.parse(json['startTime']),
      endTime: DateTime.parse(json['endTime']),
      durationInSeconds: json['durationInSeconds'],
      category: json['category'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'appName': appName,
      'startTime': startTime.toIso8601String(),
      'endTime': endTime.toIso8601String(),
      'durationInSeconds': durationInSeconds,
      'category': category,
    };
  }
}

class Employee {
  final String id;
  final String name;
  final String email;
  final String role;
  final String? profileImageUrl;
  final int totalActiveTimeToday;
  final int totalActiveDaysThisWeek;
  final double productivityScore;

  Employee({
    required this.id,
    required this.name,
    required this.email,
    required this.role,
    this.profileImageUrl,
    required this.totalActiveTimeToday,
    required this.totalActiveDaysThisWeek,
    required this.productivityScore,
  });

  factory Employee.fromJson(Map<String, dynamic> json) {
    return Employee(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      role: json['role'],
      profileImageUrl: json['profileImageUrl'],
      totalActiveTimeToday: json['totalActiveTimeToday'],
      totalActiveDaysThisWeek: json['totalActiveDaysThisWeek'],
      productivityScore: json['productivityScore'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'role': role,
      'profileImageUrl': profileImageUrl,
      'totalActiveTimeToday': totalActiveTimeToday,
      'totalActiveDaysThisWeek': totalActiveDaysThisWeek,
      'productivityScore': productivityScore,
    };
  }

  String get formattedActiveTime {
    final hours = totalActiveTimeToday ~/ 3600;
    final minutes = (totalActiveTimeToday % 3600) ~/ 60;
    return '$hours h $minutes m';
  }
}