/// Supabase connection details come from build flags, not from the source
/// code, so they never get committed to git.
///
/// Run with:
///   flutter run --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
///               --dart-define=SUPABASE_KEY=your-publishable-key
///
/// If these are empty, the app falls back to the fake dev accounts.
const supabaseUrl = String.fromEnvironment('SUPABASE_URL');
const supabaseKey = String.fromEnvironment('SUPABASE_KEY');

bool get backendConfigured => supabaseUrl.isNotEmpty && supabaseKey.isNotEmpty;
