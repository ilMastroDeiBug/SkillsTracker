import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/daily_log.dart';
import '../domain/repositories/daily_log_repository.dart';

/// Supabase implementation of [DailyLogRepository].
///
/// Handles all CRUD operations against the `daily_logs` table.
/// Maps between the domain [DailyLog] entity and Supabase JSON rows.
class SupabaseDailyLogRepositoryImpl implements DailyLogRepository {
  final SupabaseClient _client;

  const SupabaseDailyLogRepositoryImpl(this._client);

  @override
  Future<DailyLog?> getByDate(DateTime date) async {
    final dateStr =
        '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

    final response = await _client
        .from(AppConstants.dailyLogsTable)
        .select()
        .eq('date', dateStr)
        .maybeSingle();

    if (response == null) return null;
    return DailyLog.fromMap(response);
  }

  @override
  Future<DailyLog> save(DailyLog log) async {
    final data = log.toMap();

    final response = await _client
        .from(AppConstants.dailyLogsTable)
        .upsert(data, onConflict: 'date')
        .select()
        .single();

    return DailyLog.fromMap(response);
  }

  @override
  Future<List<DailyLog>> getRange(DateTime start, DateTime end) async {
    final startStr =
        '${start.year}-${start.month.toString().padLeft(2, '0')}-${start.day.toString().padLeft(2, '0')}';
    final endStr =
        '${end.year}-${end.month.toString().padLeft(2, '0')}-${end.day.toString().padLeft(2, '0')}';

    final response = await _client
        .from(AppConstants.dailyLogsTable)
        .select()
        .gte('date', startStr)
        .lte('date', endStr)
        .order('date');

    return response.map<DailyLog>((row) => DailyLog.fromMap(row)).toList();
  }

  @override
  Future<void> delete(String id) async {
    await _client
        .from(AppConstants.dailyLogsTable)
        .delete()
        .eq('id', id);
  }
}
