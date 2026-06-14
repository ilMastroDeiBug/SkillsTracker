import '../entities/daily_log.dart';

/// Contract for [DailyLog] data access.
///
/// Implementations live in the `data/` layer (e.g., Supabase).
/// The domain layer depends only on this abstraction, never on
/// concrete implementations — following the Dependency Inversion Principle.
abstract class DailyLogRepository {
  /// Retrieves the [DailyLog] for a specific [date], or `null` if none exists.
  Future<DailyLog?> getByDate(DateTime date);

  /// Persists a [DailyLog]. Creates a new record or updates an existing one (upsert).
  Future<DailyLog> save(DailyLog log);

  /// Retrieves all [DailyLog] entries within the date range [start] to [end] (inclusive).
  Future<List<DailyLog>> getRange(DateTime start, DateTime end);

  /// Deletes the [DailyLog] with the given [id].
  Future<void> delete(String id);
}
