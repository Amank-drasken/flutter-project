import 'package:flutter/material.dart';
import '../models/project_model.dart';
import '../services/api_service.dart';

/// Project Provider - Manages project data and API state
/// Uses ChangeNotifier for simple state management
/// Handles loading, success, and error states
class ProjectProvider extends ChangeNotifier {
  // Project list
  List<ProjectModel> _projects = [];

  // Loading state
  bool _isLoading = false;

  // Error message
  String? _errorMessage;

  // Getters
  List<ProjectModel> get projects => _projects;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  /// Fetch projects from API
  /// Sets loading state, clears previous errors, fetches data
  /// Handles errors gracefully with error messages
  Future<void> fetchProjects() async {
    try {
      // Set loading state
      _isLoading = true;
      _errorMessage = null;
      notifyListeners();

      // Fetch projects from API
      final projects = await ApiService.fetchProjects();

      // Update state
      _projects = projects;
      _isLoading = false;
      _errorMessage = null;
      notifyListeners();
    } catch (e) {
      // Handle error
      _isLoading = false;
      _errorMessage = e.toString().replaceFirst('Exception: ', '');
      notifyListeners();
    }
  }

  /// Clear projects and reset state
  void clearProjects() {
    _projects = [];
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }

  /// Toggle project completion status (local only)
  void toggleProjectCompletion(int projectId) {
    final index = _projects.indexWhere((p) => p.id == projectId);
    if (index != -1) {
      _projects[index] = _projects[index].copyWith(
        completed: !_projects[index].completed,
      );
      notifyListeners();
    }
  }
}
