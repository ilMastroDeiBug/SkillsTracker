import '../entities/project.dart';

/// Contract for [Project] data access.
abstract class ProjectRepository {
  /// Retrieves all projects.
  Future<List<Project>> getAll();

  /// Retrieves a project by [id].
  Future<Project?> getById(String id);

  /// Persists a [Project]. Creates or updates (upsert).
  Future<Project> save(Project project);

  /// Deletes a project by [id].
  Future<void> delete(String id);
}
