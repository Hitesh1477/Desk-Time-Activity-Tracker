import 'package:flutter/material.dart';
import '../models/timesheet.dart';

class TimesheetProvider with ChangeNotifier {
  List<TimeEntry> _timeEntries = [];
  bool _isLoading = false;
  String? _error;

  List<TimeEntry> get timeEntries => _timeEntries;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchTimeEntries() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock data - in a real app, this would be an API call
      _timeEntries = [
        TimeEntry(
          id: '1',
          userId: '3',
          userName: 'John Designer',
          projectId: '1',
          projectName: 'Website Redesign',
          taskId: '1',
          taskName: 'Design new dashboard',
          date: DateTime.now().subtract(const Duration(days: 1)),
          hours: 6.5,
          description: 'Created wireframes for the dashboard',
          approved: true,
          approvedById: '2',
          approvedAt: DateTime.now(),
        ),
        TimeEntry(
          id: '2',
          userId: '4',
          userName: 'Jane Developer',
          projectId: '1',
          projectName: 'Website Redesign',
          taskId: '2',
          taskName: 'Implement user authentication',
          date: DateTime.now().subtract(const Duration(days: 1)),
          hours: 8.0,
          description: 'Implemented login functionality',
          approved: false,
        ),
        TimeEntry(
          id: '3',
          userId: '5',
          userName: 'Bob Writer',
          projectId: '2',
          projectName: 'Mobile App Development',
          taskId: '3',
          taskName: 'Write API documentation',
          date: DateTime.now().subtract(const Duration(days: 2)),
          hours: 4.5,
          description: 'Documented user endpoints',
          approved: false,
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

  Future<bool> approveTimeEntry(String timeEntryId, String approvedById) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Update in local list
      final index = _timeEntries.indexWhere((entry) => entry.id == timeEntryId);
      if (index != -1) {
        _timeEntries[index] = _timeEntries[index].copyWith(
          approved: true,
          approvedById: approvedById,
          approvedAt: DateTime.now(),
        );
      }
      
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = e.toString();
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  List<TimeEntry> getTimeEntriesByProject(String projectId) {
    return _timeEntries.where((entry) => entry.projectId == projectId).toList();
  }

  List<TimeEntry> getTimeEntriesByUser(String userId) {
    return _timeEntries.where((entry) => entry.userId == userId).toList();
  }

  List<TimeEntry> getPendingApprovalTimeEntries() {
    return _timeEntries.where((entry) => !entry.approved).toList();
  }

  double getTotalHoursByProject(String projectId) {
    return _timeEntries
        .where((entry) => entry.projectId == projectId)
        .fold(0, (sum, entry) => sum + entry.hours);
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

