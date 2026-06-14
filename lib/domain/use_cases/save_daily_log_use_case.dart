import '../entities/daily_log.dart';
import '../repositories/daily_log_repository.dart';

/// Persists a [DailyLog] (create or update).
///
/// Single Responsibility: one use case, one action.
class SaveDailyLogUseCase {
  final DailyLogRepository _repository;

  const SaveDailyLogUseCase(this._repository);

  /// Saves [log] and returns the persisted entity.
  Future<DailyLog> call(DailyLog log) {
    return _repository.save(log);
  }
}
