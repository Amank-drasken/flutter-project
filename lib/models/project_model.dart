/// Project Model - Represents a single project from API
/// Used for data management and serialization
class ProjectModel {
  final int id;
  final int userId;
  final String title;
  final bool completed;
  final int progress; // 0-100 percentage

  ProjectModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.completed,
    required this.progress,
  });

  /// Create ProjectModel from JSON
  factory ProjectModel.fromJson(Map<String, dynamic> json) {
    return ProjectModel(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? 'Untitled',
      completed: json['completed'] ?? false,
      progress: json['progress'] ?? 0,
    );
  }

  /// Convert ProjectModel to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'userId': userId,
      'title': title,
      'completed': completed,
      'progress': progress,
    };
  }

  /// Create a copy of ProjectModel with optional fields replaced
  ProjectModel copyWith({
    int? id,
    int? userId,
    String? title,
    bool? completed,
    int? progress,
  }) {
    return ProjectModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      completed: completed ?? this.completed,
      progress: progress ?? this.progress,
    );
  }

  @override
  String toString() =>
      'ProjectModel(id: $id, userId: $userId, title: $title, completed: $completed, progress: $progress%)';

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is ProjectModel &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
