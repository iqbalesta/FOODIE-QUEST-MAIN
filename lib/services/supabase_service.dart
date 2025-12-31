import 'package:supabase_flutter/supabase_flutter.dart';

class SupabaseService {
  // TODO: Replace with your actual Supabase URL and Anon Key
  static const String supabaseUrl = 'https://your-supabase-url.supabase.co';
  static const String supabaseAnonKey = 'your-anon-key';

  static late SupabaseClient _client;
  static bool _initialized = false;

  static SupabaseClient get client {
    if (!_initialized) {
      throw StateError('SupabaseService not initialized. Call initialize() first.');
    }
    return _client;
  }

  static Future<void> initialize() async {
    if (_initialized) return;

    // Only initialize if we have valid credentials
    if (supabaseUrl.isNotEmpty && supabaseAnonKey.isNotEmpty && 
        !supabaseUrl.contains('your-') && !supabaseAnonKey.contains('your-')) {
      try {
        await Supabase.initialize(
          url: supabaseUrl,
          anonKey: supabaseAnonKey,
        );
        _client = Supabase.instance.client;
        _initialized = true;
      } catch (e) {
        // If initialization fails, we'll still mark as initialized to prevent repeated attempts
        _initialized = true;
        rethrow;
      }
    } else {
      // Mark as initialized even with empty credentials for testing
      _initialized = true;
    }
  }

  static void resetForTesting() {
    _initialized = false;
  }
}
