import '../entities/lifestyle_log.dart';

/// Contract for [LifestyleLog] data access.
abstract class LifestyleLogRepository {
  /// Retrieves the lifestyle log for a given [dailyLogId], or `null`.
  Future<LifestyleLog?> getByDailyLogId(String dailyLogId);

  /// Persists a [LifestyleLog]. Creates or updates (upsert).
  Future<LifestyleLog> save(LifestyleLog log);

  /// Deletes a lifestyle log by [id].
  Future<void> delete(String id);
}
