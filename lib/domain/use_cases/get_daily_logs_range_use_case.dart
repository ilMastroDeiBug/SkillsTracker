import '../entities/daily_log.dart';
import '../repositories/daily_log_repository.dart';

/// Retrieves all [DailyLog] entries within a date range.
///
/// Used by the calendar widget to show which days have data.
class GetDailyLogsRangeUseCase {
  final DailyLogRepository _repository;

  const GetDailyLogsRangeUseCase(this._repository);

  /// Returns all daily logs between [start] and [end] (inclusive).
  Future<List<DailyLog>> call(DateTime start, DateTime end) {
    return _repository.getRange(start, end);
  }
}
