import '../entities/lifestyle_log.dart';
import '../repositories/lifestyle_log_repository.dart';

/// Retrieves the lifestyle log for a daily log.
class GetLifestyleLogUseCase {
  final LifestyleLogRepository _repository;

  const GetLifestyleLogUseCase(this._repository);

  Future<LifestyleLog?> call(String dailyLogId) {
    return _repository.getByDailyLogId(dailyLogId);
  }
}
