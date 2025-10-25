import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:travel_app_demo/model/travel_post.dart';
import 'dart:io';

class TravelPostService {
  final supabase = Supabase.instance.client;

  Future<List<TravelPost>> getAllPosts() async {
    try {
      final data = await supabase
          .from('travel_posts')
          .select('*')
          .order('created_at', ascending: false);

      List<TravelPost> posts = [];
      for (var item in data) {
        posts.add(TravelPost.fromMap(item));
      }
      return posts;
    } catch (e) {
      print('Error getting posts: $e');
      return [];
    }
  }

Future<void> addPost({
  required String title,
  required String description,
  required String location,
  File? imageFile,
}) async {
  try {
    print(' Title: $title');
    print(' Location: $location');
    print('Description: $description');
    print('image: ${imageFile != null}');

    String? imageUrl;
    
    if (imageFile != null) {
      final String fileName = '${DateTime.now().millisecondsSinceEpoch}.jpg';
      
      await supabase.storage
          .from('images')
          .upload(fileName, imageFile);

      imageUrl = supabase.storage
          .from('images')
          .getPublicUrl(fileName);
      
      print(' Image uploaded: $imageUrl');
    }
    final response = await supabase.from('travel_posts').insert({
      'title': title,
      'description': description,
      'location': location,
      'image_url': imageUrl, 
      'created_at':DateTime.now().toIso8601String(),
      'is_favorited': false
    }).select(); 

    print(' Post created successfully!');
    print('Response: $response');

  } catch (e) {
    print(' Error details: ${e.toString()}');
    rethrow; 
  }
}
  Future<void> updatePost(String id, String newTitle, String newDescription, String newLocation) async {
    try {
      await supabase.from('travel_posts').update({
        'title': newTitle,
        'description': newDescription,
        'location': newLocation,
      }).eq('id', id);
    } catch (e) {
      print('Error updating post: $e');
    }
  }

  Future<void> deletePost(String id) async {
    try {
      await supabase.from('travel_posts').delete().eq('id', id);
    } catch (e) {
      print('Error deleting post: $e');
    }
  }

  Future<void> toggleFavorite(String postId, bool newFavoriteStatus) async {
    try {
      await supabase
          .from('travel_posts')
          .update({'is_favorited': newFavoriteStatus})
          .eq('id', postId);
    } catch (e) {
      print('Error toggling favorite: $e');
      rethrow;
    }
  }

  Future<String?> uploadProfileImage(String userId, File imageFile) async {
    try {
      final String fileName = 'profile_$userId.jpg';
      
      await supabase.storage
          .from('images')
          .upload(fileName, imageFile);

      return supabase.storage
          .from('images')
          .getPublicUrl(fileName);
      
    } catch (e) {
      print(' Error uploading profile image: $e');
      rethrow;
    }
  }

  Future<String?> getProfileImageUrl(String userId) async {
    try {
      final String fileName = 'profile_$userId.jpg';
      return supabase.storage
          .from('images')
          .getPublicUrl(fileName);
    } catch (e) {
      print(' Error getting profile image: $e');
      return null;
    }
  }
}