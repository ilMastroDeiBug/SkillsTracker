import '../entities/productivity_log.dart';
import '../repositories/productivity_log_repository.dart';

/// Persists a productivity log entry.
class SaveProductivityLogUseCase {
  final ProductivityLogRepository _repository;

  const SaveProductivityLogUseCase(this._repository);

  Future<ProductivityLog> call(ProductivityLog log) {
    return _repository.save(log);
  }
}
