import '../entities/lifestyle_log.dart';
import '../repositories/lifestyle_log_repository.dart';

/// Persists a lifestyle log entry.
class SaveLifestyleLogUseCase {
  final LifestyleLogRepository _repository;

  const SaveLifestyleLogUseCase(this._repository);

  Future<LifestyleLog> call(LifestyleLog log) {
    return _repository.save(log);
  }
}
