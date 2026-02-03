import 'package:flutter/material.dart';
import '../models/tracking.dart';

class TrackingProvider with ChangeNotifier {
  List<Employee> _employees = [];
  Map<String, List<TrackingActivity>> _employeeActivities = {};
  bool _isLoading = false;
  String? _error;

  List<Employee> get employees => _employees;
  bool get isLoading => _isLoading;
  String? get error => _error;

  List<TrackingActivity> getActivitiesForEmployee(String employeeId) {
    return _employeeActivities[employeeId] ?? [];
  }

  Future<void> fetchEmployees() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      _employees = [
        Employee(
          id: '3',
          name: 'John Designer',
          email: 'john@example.com',
          role: 'Designer',
          totalActiveTimeToday: 25200,
          totalActiveDaysThisWeek: 5,
          productivityScore: 85.5,
        ),
        Employee(
          id: '4',
          name: 'Jane Developer',
          email: 'jane@example.com',
          role: 'Developer',
          totalActiveTimeToday: 28800,
          totalActiveDaysThisWeek: 4,
          productivityScore: 92.0,
        ),
        Employee(
          id: '5',
          name: 'Bob Writer',
          email: 'bob@example.com',
          role: 'Content Writer',
          totalActiveTimeToday: 18000,
          totalActiveDaysThisWeek: 3,
          productivityScore: 78.3,
        ),
        Employee(
          id: '6',
          name: 'Alice Tester',
          email: 'alice@example.com',
          role: 'QA Engineer',
          totalActiveTimeToday: 23400,
          totalActiveDaysThisWeek: 5,
          productivityScore: 88.7,
        ),
        Employee(
          id: '7',
          name: 'Charlie Manager',
          email: 'charlie@example.com',
          role: 'Project Manager',
          totalActiveTimeToday: 27000,
          totalActiveDaysThisWeek: 5,
          productivityScore: 90.2,
        ),
      ];
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> fetchEmployeeActivities(String employeeId) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      await Future.delayed(const Duration(seconds: 1));
      final employee = _employees.firstWhere(
        (emp) => emp.id == employeeId,
        orElse: () => Employee(
          id: employeeId,
          name: 'Unknown',
          email: 'unknown@example.com',
          role: 'Unknown',
          totalActiveTimeToday: 0,
          totalActiveDaysThisWeek: 0,
          productivityScore: 0,
        ),
      );

      final activities = [
        TrackingActivity(
          id: '1',
          userId: employeeId,
          userName: employee.name,
          appName: 'Visual Studio Code',
          startTime: DateTime.now().subtract(const Duration(hours: 4)),
          endTime: DateTime.now().subtract(const Duration(hours: 2)),
          durationInSeconds: 7200,
          category: 'Development',
        ),
        TrackingActivity(
          id: '2',
          userId: employeeId,
          userName: employee.name,
          appName: 'Slack',
          startTime: DateTime.now().subtract(const Duration(hours: 6)),
          endTime: DateTime.now().subtract(const Duration(hours: 5, minutes: 30)),
          durationInSeconds: 1800,
          category: 'Communication',
        ),
        TrackingActivity(
          id: '3',
          userId: employeeId,
          userName: employee.name,
          appName: 'Chrome - Jira',
          startTime: DateTime.now().subtract(const Duration(hours: 8)),
          endTime: DateTime.now().subtract(const Duration(hours: 7)),
          durationInSeconds: 3600,
          category: 'Project Management',
        ),
        TrackingActivity(
          id: '4',
          userId: employeeId,
          userName: employee.name,
          appName: 'Figma',
          startTime: DateTime.now().subtract(const Duration(hours: 2)),
          endTime: DateTime.now().subtract(const Duration(hours: 1)),
          durationInSeconds: 3600,
          category: 'Design',
        ),
        TrackingActivity(
          id: '5',
          userId: employeeId,
          userName: employee.name,
          appName: 'Microsoft Teams',
          startTime: DateTime.now().subtract(const Duration(hours: 5)),
          endTime: DateTime.now().subtract(const Duration(hours: 4, minutes: 15)),
          durationInSeconds: 2700,
          category: 'Meeting',
        ),
        TrackingActivity(
          id: '6',
          userId: employeeId,
          userName: employee.name,
          appName: 'Chrome - Google Docs',
          startTime: DateTime.now().subtract(const Duration(hours: 1)),
          endTime: DateTime.now().subtract(const Duration(minutes: 15)),
          durationInSeconds: 2700,
          category: 'Documentation',
        ),
      ];
      _employeeActivities[employeeId] = activities;
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}