import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/lifestyle_log.dart';
import '../domain/repositories/lifestyle_log_repository.dart';

/// Supabase implementation of [LifestyleLogRepository].
class SupabaseLifestyleLogRepositoryImpl implements LifestyleLogRepository {
  final SupabaseClient _client;

  const SupabaseLifestyleLogRepositoryImpl(this._client);

  @override
  Future<LifestyleLog?> getByDailyLogId(String dailyLogId) async {
    final response = await _client
        .from(AppConstants.lifestyleLogsTable)
        .select()
        .eq('daily_log_id', dailyLogId)
        .maybeSingle();

    if (response == null) return null;
    return LifestyleLog.fromMap(response);
  }

  @override
  Future<LifestyleLog> save(LifestyleLog log) async {
    final response = await _client
        .from(AppConstants.lifestyleLogsTable)
        .upsert(log.toMap())
        .select()
        .single();

    return LifestyleLog.fromMap(response);
  }

  @override
  Future<void> delete(String id) async {
    await _client
        .from(AppConstants.lifestyleLogsTable)
        .delete()
        .eq('id', id);
  }
}
