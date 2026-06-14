import 'package:supabase_flutter/supabase_flutter.dart';

import '../core/constants.dart';
import '../domain/entities/project.dart';
import '../domain/repositories/project_repository.dart';

/// Supabase implementation of [ProjectRepository].
class SupabaseProjectRepositoryImpl implements ProjectRepository {
  final SupabaseClient _client;

  const SupabaseProjectRepositoryImpl(this._client);

  @override
  Future<List<Project>> getAll() async {
    final response = await _client
        .from(AppConstants.projectsTable)
        .select()
        .order('name');

    return response.map<Project>((row) => Project.fromMap(row)).toList();
  }

  @override
  Future<Project?> getById(String id) async {
    final response = await _client
        .from(AppConstants.projectsTable)
        .select()
        .eq('id', id)
        .maybeSingle();

    if (response == null) return null;
    return Project.fromMap(response);
  }

  @override
  Future<Project> save(Project project) async {
    final response = await _client
        .from(AppConstants.projectsTable)
        .upsert(project.toMap())
        .select()
        .single();

    return Project.fromMap(response);
  }

  @override
  Future<void> delete(String id) async {
    await _client.from(AppConstants.projectsTable).delete().eq('id', id);
  }
}
