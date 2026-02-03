class Project {
  final String id;
  final String name;
  final String description;
  final DateTime startDate;
  final DateTime? endDate;
  final String managerId;
  final String managerName;
  final List<String> teamMemberIds;
  final bool isActive;

  Project({
    required this.id,
    required this.name,
    required this.description,
    required this.startDate,
    this.endDate,
    required this.managerId,
    required this.managerName,
    required this.teamMemberIds,
    this.isActive = true,
  });

  factory Project.fromJson(Map<String, dynamic> json) {
    return Project(
      id: json['id'],
      name: json['name'],
      description: json['description'],
      startDate: DateTime.parse(json['startDate']),
      endDate: json['endDate'] != null ? DateTime.parse(json['endDate']) : null,
      managerId: json['managerId'],
      managerName: json['managerName'],
      teamMemberIds: List<String>.from(json['teamMemberIds'] ?? []),
      isActive: json['isActive'] ?? true,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'startDate': startDate.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
      'managerId': managerId,
      'managerName': managerName,
      'teamMemberIds': teamMemberIds,
      'isActive': isActive,
    };
  }
}

