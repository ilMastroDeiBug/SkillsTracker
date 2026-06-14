import '../entities/productivity_log.dart';

/// Contract for [ProductivityLog] data access.
abstract class ProductivityLogRepository {
  /// Retrieves all productivity logs for a given [dailyLogId].
  Future<List<ProductivityLog>> getByDailyLogId(String dailyLogId);

  /// Persists a [ProductivityLog]. Creates or updates (upsert).
  Future<ProductivityLog> save(ProductivityLog log);

  /// Deletes a productivity log by [id].
  Future<void> delete(String id);
}
