import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/mtb_log.dart';
import '../domain/repositories/mtb_log_repository.dart';

/// Supabase implementation of [MtbLogRepository].
///
/// Handles all CRUD operations against the `mtb_logs` table.
/// Each MTB log is uniquely linked to a daily_log via `daily_log_id`.
class SupabaseMtbLogRepositoryImpl implements MtbLogRepository {
  final SupabaseClient _client;

  const SupabaseMtbLogRepositoryImpl(this._client);

  @override
  Future<MtbLog?> getByDailyLogId(String dailyLogId) async {
    final response = await _client
        .from(AppConstants.mtbLogsTable)
        .select()
        .eq('daily_log_id', dailyLogId)
        .maybeSingle();

    if (response == null) return null;
    return MtbLog.fromMap(response);
  }

  @override
  Future<MtbLog> save(MtbLog log) async {
    final data = log.toMap();

    final response = await _client
        .from(AppConstants.mtbLogsTable)
        .upsert(data)
        .select()
        .single();

    return MtbLog.fromMap(response);
  }

  @override
  Future<void> delete(String id) async {
    await _client
        .from(AppConstants.mtbLogsTable)
        .delete()
        .eq('id', id);
  }
}
