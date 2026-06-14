import '../entities/productivity_log.dart';
import '../repositories/productivity_log_repository.dart';

/// Retrieves productivity logs for a daily log.
class GetProductivityLogsUseCase {
  final ProductivityLogRepository _repository;

  const GetProductivityLogsUseCase(this._repository);

  Future<List<ProductivityLog>> call(String dailyLogId) {
    return _repository.getByDailyLogId(dailyLogId);
  }
}
