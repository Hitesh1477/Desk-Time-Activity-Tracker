import 'package:flutter/material.dart';
import '../models/task.dart';

class TaskProvider with ChangeNotifier {
  List<Task> _tasks = [];
  bool _isLoading = false;
  String? _error;

  List<Task> get tasks => _tasks;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchTasks() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Mock data - in a real app, this would be an API call
      _tasks = [
        Task(
          id: '1',
          title: 'Design new dashboard',
          description: 'Create wireframes for the new admin dashboard',
          dueDate: DateTime.now().add(const Duration(days: 7)),
          assignedToId: '3',
          assignedToName: 'John Designer',
          projectId: '1',
          projectName: 'Website Redesign',
          status: TaskStatus.inProgress,
          createdAt: DateTime.now().subtract(const Duration(days: 2)),
          createdById: '2',
        ),
        Task(
          id: '2',
          title: 'Implement user authentication',
          description: 'Add login and registration functionality',
          dueDate: DateTime.now().add(const Duration(days: 3)),
          assignedToId: '4',
          assignedToName: 'Jane Developer',
          projectId: '1',
          projectName: 'Website Redesign',
          status: TaskStatus.pending,
          createdAt: DateTime.now().subtract(const Duration(days: 1)),
          createdById: '2',
        ),
        Task(
          id: '3',
          title: 'Write API documentation',
          description: 'Document all API endpoints for the mobile app',
          dueDate: DateTime.now().add(const Duration(days: 5)),
          assignedToId: '5',
          assignedToName: 'Bob Writer',
          projectId: '2',
          projectName: 'Mobile App Development',
          status: TaskStatus.completed,
          createdAt: DateTime.now().subtract(const Duration(days: 5)),
          createdById: '2',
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

  Future<bool> createTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Add to local list
      _tasks.add(task);
      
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

  Future<bool> updateTask(Task task) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Update in local list
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = task;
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

  Future<bool> deleteTask(String taskId) async {
    _isLoading = true;
    notifyListeners();

    try {
      // Simulate API call
      await Future.delayed(const Duration(seconds: 1));
      
      // Remove from local list
      _tasks.removeWhere((task) => task.id == taskId);
      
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

  Task? getTaskById(String id) {
    try {
      return _tasks.firstWhere((task) => task.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Task> getTasksByProject(String projectId) {
    return _tasks.where((task) => task.projectId == projectId).toList();
  }

  List<Task> getTasksByStatus(TaskStatus status) {
    return _tasks.where((task) => task.status == status).toList();
  }

  void clearError() {
    _error = null;
    notifyListeners();
  }
}

