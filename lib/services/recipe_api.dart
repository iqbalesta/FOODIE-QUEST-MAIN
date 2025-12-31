import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/recipe.dart';
import 'supabase_service.dart';

class RecipeApi {
  SupabaseClient? _client;

  SupabaseClient get _supabaseClient {
    if (_client != null) {
      return _client!;
    }
    _client = SupabaseService.client;
    return _client!;
  }

  Future<List<Recipe>> getRecipes() async {
    try {
      final response = await _supabaseClient
          .from('recipes')
          .select()
          .order('created_at', ascending: false)
          .timeout(const Duration(seconds: 10));

      final List<dynamic> data = response as List<dynamic>;
      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to fetch recipes: $e');
    }
  }

  Future<List<Recipe>> searchRecipes(String query) async {
    try {
      final response = await _supabaseClient
          .from('recipes')
          .select()
          .ilike('title', '%$query%')
          .order('created_at', ascending: false);

      final List<dynamic> data = response as List<dynamic>;
      return data.map((json) => Recipe.fromJson(json)).toList();
    } catch (e) {
      throw Exception('Failed to search recipes: $e');
    }
  }
}
