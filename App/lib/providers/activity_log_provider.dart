import 'package:flutter/material.dart';
import '../models/activity_log.dart';

class ActivityLogProvider with ChangeNotifier {
  List<ActivityLog> _activityLogs = [];
  bool _isLoading = false;
  String? _error;

  List<ActivityLog> get activityLogs => _activityLogs;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchActivityLogs() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));

      // Mock data - in a real app, this would be an API call
      _activityLogs = [
        ActivityLog(
          id: '1',
          userId: '3',
          userName: 'user',
          app: 'desktopactivitytracker/save_activity.php - Google Chrome',
          startTime: DateTime(2025, 3, 28, 12, 35, 43),
          endTime: DateTime(2025, 3, 28, 12, 36, 9),
          durationSeconds: 20,
          category: ActivityCategory.active,
          isValid: true,
        ),
        ActivityLog(
          id: '2',
          userId: '3',
          userName: 'user',
          app: 'Idle Time',
          startTime: DateTime(2025, 3, 28, 12, 20, 47),
          endTime: DateTime(2025, 3, 28, 12, 21, 46),
          durationSeconds: 60,
          category: ActivityCategory.idle,
          isValid: false,
        ),
        ActivityLog(
          id: '3',
          userId: '3',
          userName: 'user',
          app: 'desktopactivitytracker/save_activity.php - ceabhan\'s team Workspace',
          startTime: DateTime(2025, 3, 28, 12, 27, 11),
          endTime: DateTime(2025, 3, 28, 12, 27, 46),
          durationSeconds: 35,
          category: ActivityCategory.active,
          isValid: true,
        ),
        ActivityLog(
          id: '4',
          userId: '3',
          userName: 'user',
          app: 'Idle Time',
          startTime: DateTime(2025, 3, 28, 12, 20, 34),
          endTime: DateTime(2025, 3, 28, 12, 26, 50),
          durationSeconds: 376,
          category: ActivityCategory.idle,
          isValid: false,
        ),
        ActivityLog(
          id: '5',
          userId: '3',
          userName: 'user',
          app: 'Idle Time',
          startTime: DateTime(2025, 3, 28, 12, 15, 49),
          endTime: DateTime(2025, 3, 28, 12, 20, 34),
          durationSeconds: 45,
          category: ActivityCategory.idle,
          isValid: false,
        ),
        ActivityLog(
          id: '6',
          userId: '3',
          userName: 'user',
          app: 'Google Chrome',
          startTime: DateTime(2025, 3, 28, 12, 11, 42),
          endTime: DateTime(2025, 3, 28, 12, 14, 32),
          durationSeconds: 70,
          category: ActivityCategory.active,
          isValid: true,
        ),
        ActivityLog(
          id: '7',
          userId: '3',
          userName: 'user',
          app: 'Activity Tracker',
          startTime: DateTime(2025, 3, 28, 12, 11, 22),
          endTime: DateTime(2025, 3, 28, 12, 11, 42),
          durationSeconds: 5,
          category: ActivityCategory.active,
          isValid: true,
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

  List<ActivityLog> getActivityLogsByUser(String userId) {
    return _activityLogs.where((log) => log.userId == userId).toList();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}