import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/productivity_log.dart';
import '../domain/repositories/productivity_log_repository.dart';

/// Supabase implementation of [ProductivityLogRepository].
class SupabaseProductivityLogRepositoryImpl
    implements ProductivityLogRepository {
  final SupabaseClient _client;

  const SupabaseProductivityLogRepositoryImpl(this._client);

  @override
  Future<List<ProductivityLog>> getByDailyLogId(String dailyLogId) async {
    final response = await _client
        .from(AppConstants.productivityLogsTable)
        .select()
        .eq('daily_log_id', dailyLogId)
        .order('created_at');

    return response
        .map<ProductivityLog>((row) => ProductivityLog.fromMap(row))
        .toList();
  }

  @override
  Future<ProductivityLog> save(ProductivityLog log) async {
    final response = await _client
        .from(AppConstants.productivityLogsTable)
        .upsert(log.toMap())
        .select()
        .single();

    return ProductivityLog.fromMap(response);
  }

  @override
  Future<void> delete(String id) async {
    await _client
        .from(AppConstants.productivityLogsTable)
        .delete()
        .eq('id', id);
  }
}
