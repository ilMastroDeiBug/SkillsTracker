import '../entities/mtb_log.dart';
import '../repositories/mtb_log_repository.dart';

/// Retrieves the [MtbLog] associated with a specific daily log.
///
/// Single Responsibility: one use case, one action.
class GetMtbLogUseCase {
  final MtbLogRepository _repository;

  const GetMtbLogUseCase(this._repository);

  /// Returns the [MtbLog] for [dailyLogId], or `null` if none exists.
  Future<MtbLog?> call(String dailyLogId) {
    return _repository.getByDailyLogId(dailyLogId);
  }
}
