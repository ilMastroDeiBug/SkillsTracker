import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Persists a project.
class SaveProjectUseCase {
  final ProjectRepository _repository;

  const SaveProjectUseCase(this._repository);

  Future<Project> call(Project project) {
    return _repository.save(project);
  }
}
