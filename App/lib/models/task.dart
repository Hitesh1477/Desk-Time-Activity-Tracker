enum TaskStatus { pending, inProgress, completed, delayed }

class Task {
  final String id;
  final String title;
  final String description;
  final DateTime dueDate;
  final String assignedToId;
  final String assignedToName;
  final String projectId;
  final String projectName;
  final TaskStatus status;
  final DateTime createdAt;
  final String createdById;
  final List<String> attachments;
  final List<Comment> comments;

  Task({
    required this.id,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.assignedToId,
    required this.assignedToName,
    required this.projectId,
    required this.projectName,
    required this.status,
    required this.createdAt,
    required this.createdById,
    this.attachments = const [],
    this.comments = const [],
  });

  factory Task.fromJson(Map<String, dynamic> json) {
    return Task(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      dueDate: DateTime.parse(json['dueDate']),
      assignedToId: json['assignedToId'],
      assignedToName: json['assignedToName'],
      projectId: json['projectId'],
      projectName: json['projectName'],
      status: TaskStatus.values.firstWhere(
        (e) => e.toString().split('.').last == json['status'],
        orElse: () => TaskStatus.pending,
      ),
      createdAt: DateTime.parse(json['createdAt']),
      createdById: json['createdById'],
      attachments: List<String>.from(json['attachments'] ?? []),
      comments: (json['comments'] as List?)
          ?.map((comment) => Comment.fromJson(comment))
          .toList() ??
          [],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'dueDate': dueDate.toIso8601String(),
      'assignedToId': assignedToId,
      'assignedToName': assignedToName,
      'projectId': projectId,
      'projectName': projectName,
      'status': status.toString().split('.').last,
      'createdAt': createdAt.toIso8601String(),
      'createdById': createdById,
      'attachments': attachments,
      'comments': comments.map((comment) => comment.toJson()).toList(),
    };
  }

  Task copyWith({
    String? id,
    String? title,
    String? description,
    DateTime? dueDate,
    String? assignedToId,
    String? assignedToName,
    String? projectId,
    String? projectName,
    TaskStatus? status,
    DateTime? createdAt,
    String? createdById,
    List<String>? attachments,
    List<Comment>? comments,
  }) {
    return Task(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      assignedToId: assignedToId ?? this.assignedToId,
      assignedToName: assignedToName ?? this.assignedToName,
      projectId: projectId ?? this.projectId,
      projectName: projectName ?? this.projectName,
      status: status ?? this.status,
      createdAt: createdAt ?? this.createdAt,
      createdById: createdById ?? this.createdById,
      attachments: attachments ?? this.attachments,
      comments: comments ?? this.comments,
    );
  }
}

class Comment {
  final String id;
  final String text;
  final String userId;
  final String userName;
  final DateTime createdAt;

  Comment({
    required this.id,
    required this.text,
    required this.userId,
    required this.userName,
    required this.createdAt,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'],
      text: json['text'],
      userId: json['userId'],
      userName: json['userName'],
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'text': text,
      'userId': userId,
      'userName': userName,
      'createdAt': createdAt.toIso8601String(),
    };
  }
}

