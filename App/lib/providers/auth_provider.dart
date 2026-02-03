import 'package:flutter/material.dart';
import '../models/user.dart';

class AuthProvider with ChangeNotifier {
  User? _currentUser;
  bool _isLoading = false;
  String? _error;

  // Getters
  User? get currentUser => _currentUser;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isAuthenticated => _currentUser != null;
  bool get isAdmin => _currentUser?.isAdmin ?? false;
  bool get isProjectManager => _currentUser?.isProjectManager ?? false;

  /// Initializes the provider with a default admin user.
  AuthProvider() {
    setDefaultUser();
  }

  /// Simulates a login process with email and password.
  /// Returns true if successful, false otherwise.
  Future<bool> login(String email, String password) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate network delay
      await Future.delayed(const Duration(seconds: 1));

      if (email == 'admin@example.com' && password == 'password') {
        _currentUser = User(
          id: '1',
          name: 'Admin User',
          email: 'admin@example.com',
          role: UserRole.admin,
        );
      } else if (email == 'pm@example.com' && password == 'password') {
        _currentUser = User(
          id: '2',
          name: 'Project Manager',
          email: 'pm@example.com',
          role: UserRole.projectManager,
        );
      } else {
        _error = 'Invalid email or password';
        _isLoading = false;
        notifyListeners();
        return false;
      }

      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Login failed: ${e.toString()}';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  /// Logs out the current user and resets to the default admin user.
  void logout() {
    setDefaultUser();
  }

  /// Clears any error message.
  void clearError() {
    if (_error != null) {
      _error = null;
      notifyListeners();
    }
  }

  /// Sets the default user as an admin, used on initialization and logout.
  void setDefaultUser() {
    _currentUser = User(
      id: '1',
      name: 'Admin User',
      email: 'admin@example.com',
      role: UserRole.admin,
    );
    _isLoading = false;
    _error = null;
    notifyListeners();
  }

  /// Switches the current user to a Project Manager role for testing or demo purposes.
  void switchToProjectManager() {
    _currentUser = User(
      id: '2',
      name: 'Project Manager',
      email: 'pm@example.com',
      role: UserRole.projectManager,
    );
    notifyListeners();
  }
}