import '../entities/mtb_log.dart';

/// Contract for [MtbLog] data access.
///
/// Implementations live in the `data/` layer.
/// Each [MtbLog] is linked to a specific [DailyLog] via `dailyLogId`.
abstract class MtbLogRepository {
  /// Retrieves the [MtbLog] associated with a [dailyLogId], or `null` if none exists.
  Future<MtbLog?> getByDailyLogId(String dailyLogId);

  /// Persists an [MtbLog]. Creates a new record or updates an existing one (upsert).
  Future<MtbLog> save(MtbLog log);

  /// Deletes the [MtbLog] with the given [id].
  Future<void> delete(String id);
}
