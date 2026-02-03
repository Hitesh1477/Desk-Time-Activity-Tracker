class TimeEntry {
  final String id;
  final String userId;
  final String userName;
  final String projectId;
  final String projectName;
  final String? taskId;
  final String? taskName;
  final DateTime date;
  final double hours;
  final String description;
  final bool approved;
  final String? approvedById;
  final DateTime? approvedAt;

  TimeEntry({
    required this.id,
    required this.userId,
    required this.userName,
    required this.projectId,
    required this.projectName,
    this.taskId,
    this.taskName,
    required this.date,
    required this.hours,
    required this.description,
    this.approved = false,
    this.approvedById,
    this.approvedAt,
  });

  factory TimeEntry.fromJson(Map<String, dynamic> json) {
    return TimeEntry(
      id: json['id'],
      userId: json['userId'],
      userName: json['userName'],
      projectId: json['projectId'],
      projectName: json['projectName'],
      taskId: json['taskId'],
      taskName: json['taskName'],
      date: DateTime.parse(json['date']),
      hours: json['hours'].toDouble(),
      description: json['description'],
      approved: json['approved'] ?? false,
      approvedById: json['approvedById'],
      approvedAt: json['approvedAt'] != null
          ? DateTime.parse(json['approvedAt'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'userName': userName,
      'projectId': projectId,
      'projectName': projectName,
      'taskId': taskId,
      'taskName': taskName,
      'date': date.toIso8601String(),
      'hours': hours,
      'description': description,
      'approved': approved,
      'approvedById': approvedById,
      'approvedAt': approvedAt?.toIso8601String(),
    };
  }

  TimeEntry copyWith({
    String? id,
    String? userId,
    String? userName,
    String? projectId,
    String? projectName,
    String? taskId,
    String? taskName,
    DateTime? date,
    double? hours,
    String? description,
    bool? approved,
    String? approvedById,
    DateTime? approvedAt,
  }) {
    return TimeEntry(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      userName: userName ?? this.userName,
      projectId: projectId ?? this.projectId,
      projectName: projectName ?? this.projectName,
      taskId: taskId ?? this.taskId,
      taskName: taskName ?? this.taskName,
      date: date ?? this.date,
      hours: hours ?? this.hours,
      description: description ?? this.description,
      approved: approved ?? this.approved,
      approvedById: approvedById ?? this.approvedById,
      approvedAt: approvedAt ?? this.approvedAt,
    );
  }
}

