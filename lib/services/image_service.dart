import 'package:flutter/foundation.dart';
import 'dart:io';
import 'package:supabase_flutter/supabase_flutter.dart';
import '../models/food_photo.dart';
import 'supabase_service.dart';

class ImageService {
  SupabaseClient? _client;

  SupabaseClient get _supabaseClient {
    if (_client != null) {
      return _client!;
    }
    _client = SupabaseService.client;
    return _client!;
  }

  Future<String?> uploadImage(File imageFile) async {
    try {
      final fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      final path = 'uploads/$fileName';

      await _supabaseClient.storage.from('food-photos').upload(
            path,
            imageFile,
            fileOptions: const FileOptions(cacheControl: '3600', upsert: false),
          );

      final imageUrl = _supabaseClient.storage.from('food-photos').getPublicUrl(path);

      return imageUrl;
    } catch (e) {
      debugPrint('Error uploading image: $e');
      return null;
    }
  }

  Future<void> savePhotoData(String imageUrl, String caption) async {
    await _supabaseClient.from('food_photos').insert({
      'image_url': imageUrl,
      'caption': caption,
    });
  }

  Future<List<FoodPhoto>> getPhotos() async {
    final response = await _supabaseClient
        .from('food_photos')
        .select()
        .order('created_at', ascending: false);

    final List<dynamic> data = response as List<dynamic>;
    return data.map((json) => FoodPhoto.fromJson(json)).toList();
  }
}
