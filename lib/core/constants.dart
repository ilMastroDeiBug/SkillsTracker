/// Supabase configuration constants.
///
/// TODO: Migrate to environment variables (.env + flutter_dotenv) before release.
class AppConstants {
  AppConstants._();

  /// Supabase project URL — replace with your project URL.
  static const String supabaseUrl = 'YOUR_SUPABASE_URL';

  /// Supabase anonymous key — replace with your anon key.
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImFlaXVhcXltdmF5dm5oeGxsc2p0Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3ODE0NTkxNTAsImV4cCI6MjA5NzAzNTE1MH0.5iitDuz01kPzsBlHKHFFs88cebdwEaY7iU2C-OfSRhQ';

  /// Table names — single source of truth.
  static const String dailyLogsTable = 'daily_logs';
  static const String mtbLogsTable = 'mtb_logs';
  static const String gymExercisesTable = 'gym_exercises';
  static const String gymSetsTable = 'gym_sets';
  static const String projectsTable = 'projects';
  static const String productivityLogsTable = 'productivity_logs';
  static const String lifestyleLogsTable = 'lifestyle_logs';
}
