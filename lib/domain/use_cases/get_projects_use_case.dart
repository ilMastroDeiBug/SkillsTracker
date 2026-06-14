import '../entities/project.dart';
import '../repositories/project_repository.dart';

/// Retrieves all projects.
class GetProjectsUseCase {
  final ProjectRepository _repository;

  const GetProjectsUseCase(this._repository);

  Future<List<Project>> call() {
    return _repository.getAll();
  }
}
