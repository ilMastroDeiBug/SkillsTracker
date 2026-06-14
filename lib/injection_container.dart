import 'package:get_it/get_it.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'data/supabase_daily_log_repository.dart';
import 'data/supabase_gym_repository.dart';
import 'data/supabase_lifestyle_log_repository.dart';
import 'data/supabase_mtb_log_repository.dart';
import 'data/supabase_productivity_log_repository.dart';
import 'data/supabase_project_repository.dart';
import 'domain/repositories/daily_log_repository.dart';
import 'domain/repositories/gym_repository.dart';
import 'domain/repositories/lifestyle_log_repository.dart';
import 'domain/repositories/mtb_log_repository.dart';
import 'domain/repositories/productivity_log_repository.dart';
import 'domain/repositories/project_repository.dart';
import 'domain/use_cases/get_daily_log_use_case.dart';
import 'domain/use_cases/get_daily_logs_range_use_case.dart';
import 'domain/use_cases/get_gym_data_use_case.dart';
import 'domain/use_cases/get_lifestyle_log_use_case.dart';
import 'domain/use_cases/get_mtb_log_use_case.dart';
import 'domain/use_cases/get_productivity_logs_use_case.dart';
import 'domain/use_cases/get_projects_use_case.dart';
import 'domain/use_cases/save_daily_log_use_case.dart';
import 'domain/use_cases/save_gym_data_use_case.dart';
import 'domain/use_cases/save_lifestyle_log_use_case.dart';
import 'domain/use_cases/save_mtb_log_use_case.dart';
import 'domain/use_cases/save_productivity_log_use_case.dart';
import 'domain/use_cases/save_project_use_case.dart';
import 'presentation/controllers/daily_log_controller.dart';
import 'presentation/controllers/gym_controller.dart';
import 'presentation/controllers/lifestyle_controller.dart';
import 'presentation/controllers/mtb_log_controller.dart';
import 'presentation/controllers/productivity_controller.dart';

/// Global service locator instance.
final sl = GetIt.instance;

/// Initializes all dependencies in the correct order.
///
/// Registration strategy:
/// - **External services**: LazySingleton — one instance, created on first use.
/// - **Repositories**: LazySingleton — stateless, reusable.
/// - **Use Cases**: LazySingleton — stateless, lightweight wrappers.
/// - **Controllers**: Factory — new instance per request.
Future<void> initDependencies() async {
  // ──────────────────────────────────
  // External Services
  // ──────────────────────────────────
  sl.registerLazySingleton<SupabaseClient>(
    () => Supabase.instance.client,
  );

  // ──────────────────────────────────
  // Repositories (Data Layer)
  // ──────────────────────────────────
  sl.registerLazySingleton<DailyLogRepository>(
    () => SupabaseDailyLogRepositoryImpl(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<MtbLogRepository>(
    () => SupabaseMtbLogRepositoryImpl(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<GymRepository>(
    () => SupabaseGymRepositoryImpl(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<ProjectRepository>(
    () => SupabaseProjectRepositoryImpl(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<ProductivityLogRepository>(
    () => SupabaseProductivityLogRepositoryImpl(sl<SupabaseClient>()),
  );
  sl.registerLazySingleton<LifestyleLogRepository>(
    () => SupabaseLifestyleLogRepositoryImpl(sl<SupabaseClient>()),
  );

  // ──────────────────────────────────
  // Use Cases (Domain Layer)
  // ──────────────────────────────────

  // Daily Log
  sl.registerLazySingleton(() => GetDailyLogUseCase(sl<DailyLogRepository>()));
  sl.registerLazySingleton(() => SaveDailyLogUseCase(sl<DailyLogRepository>()));
  sl.registerLazySingleton(
      () => GetDailyLogsRangeUseCase(sl<DailyLogRepository>()));

  // MTB
  sl.registerLazySingleton(() => GetMtbLogUseCase(sl<MtbLogRepository>()));
  sl.registerLazySingleton(() => SaveMtbLogUseCase(sl<MtbLogRepository>()));

  // Gym
  sl.registerLazySingleton(() => GetGymDataUseCase(sl<GymRepository>()));
  sl.registerLazySingleton(() => SaveGymDataUseCase(sl<GymRepository>()));

  // Projects
  sl.registerLazySingleton(() => GetProjectsUseCase(sl<ProjectRepository>()));
  sl.registerLazySingleton(() => SaveProjectUseCase(sl<ProjectRepository>()));

  // Productivity
  sl.registerLazySingleton(
      () => GetProductivityLogsUseCase(sl<ProductivityLogRepository>()));
  sl.registerLazySingleton(
      () => SaveProductivityLogUseCase(sl<ProductivityLogRepository>()));

  // Lifestyle
  sl.registerLazySingleton(
      () => GetLifestyleLogUseCase(sl<LifestyleLogRepository>()));
  sl.registerLazySingleton(
      () => SaveLifestyleLogUseCase(sl<LifestyleLogRepository>()));

  // ──────────────────────────────────
  // Controllers (Presentation Layer)
  // ──────────────────────────────────
  sl.registerFactory<DailyLogController>(
    () => DailyLogController(
      sl<GetDailyLogUseCase>(),
      sl<SaveDailyLogUseCase>(),
      sl<GetDailyLogsRangeUseCase>(),
    ),
  );
  sl.registerFactory<MtbLogController>(
    () => MtbLogController(
      sl<GetMtbLogUseCase>(),
      sl<SaveMtbLogUseCase>(),
    ),
  );
  sl.registerFactory<GymController>(
    () => GymController(
      sl<GetGymDataUseCase>(),
      sl<SaveGymDataUseCase>(),
    ),
  );
  sl.registerFactory<ProductivityController>(
    () => ProductivityController(
      sl<GetProductivityLogsUseCase>(),
      sl<SaveProductivityLogUseCase>(),
      sl<GetProjectsUseCase>(),
      sl<SaveProjectUseCase>(),
    ),
  );
  sl.registerFactory<LifestyleController>(
    () => LifestyleController(
      sl<GetLifestyleLogUseCase>(),
      sl<SaveLifestyleLogUseCase>(),
    ),
  );
}
