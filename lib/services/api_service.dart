import 'package:http/http.dart' as http;
import 'dart:convert';
import 'dart:io';
import '../models/project_model.dart';

/// API Service - Handles all API calls
/// Fetches real project data from GitHub API
class ApiService {
  // GitHub API Base URL
  static const String baseUrl = 'https://api.github.com';

  // Timeout duration for API calls
  static const Duration timeoutDuration = Duration(seconds: 10);

  /// Fetch projects from GitHub API
  /// Returns list of repositories as projects
  static Future<List<ProjectModel>> fetchProjects() async {
    try {
      // Fetch repositories from popular tech organization
      final response = await http
          .get(
            Uri.parse('$baseUrl/users/flutter/repos?sort=updated&per_page=10'),
          )
          .timeout(
            timeoutDuration,
            onTimeout: () {
              throw Exception('API request timeout. Please try again.');
            },
          );

      // Check if request was successful
      if (response.statusCode == 200) {
        // Decode JSON response
        final List<dynamic> jsonList = json.decode(response.body);

        // Convert to ProjectModel list
        final projects = jsonList.asMap().entries.map((entry) {
          final index = entry.key;
          final item = entry.value as Map<String, dynamic>;

          // Calculate progress based on stargazers (for demo)
          final progress = ((item['stargazers_count'] as int? ?? 0) % 100);

          return ProjectModel(
            id: item['id'] as int,
            userId: 1,
            title: item['name'] as String? ?? 'Untitled Project',
            completed: index % 2 == 0, // Alternate completed status
            progress: progress == 0 ? 100 : progress,
          );
        }).toList();

        return projects;
      } else {
        throw Exception(
          'Failed to load projects. Status Code: ${response.statusCode}',
        );
      }
    } on SocketException catch (_) {
      throw Exception('No internet connection. Please check your connection.');
    } catch (e) {
      throw Exception('Error fetching projects: $e');
    }
  }
}
