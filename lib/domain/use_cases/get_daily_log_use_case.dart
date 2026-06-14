import '../entities/daily_log.dart';
import '../repositories/daily_log_repository.dart';

/// Retrieves a [DailyLog] for a specific date.
///
/// Single Responsibility: one use case, one action.
class GetDailyLogUseCase {
  final DailyLogRepository _repository;

  const GetDailyLogUseCase(this._repository);

  /// Returns the [DailyLog] for [date], or `null` if no entry exists.
  Future<DailyLog?> call(DateTime date) {
    return _repository.getByDate(date);
  }
}
