import 'package:flutter/foundation.dart';
import 'package:travel_app_demo/model/travel_post.dart';
import 'package:travel_app_demo/service/supabase_service.dart';
import 'dart:io';

class TravelPostController with ChangeNotifier {
  TravelPostService postService = TravelPostService();
  
  List<TravelPost> posts = [];
    List<TravelPost> favoritePosts = [];
  bool isLoading = false;
  String errorMessage = '';

  Future<void> fetchPosts() async {
    try {
      isLoading = true;
      notifyListeners();

      final fetchedPosts = await postService.getAllPosts();
      posts = fetchedPosts;
      
      isLoading = false;
      notifyListeners();
    } catch (e) {
      errorMessage = 'Failed to load posts: $e';
      isLoading = false;
      notifyListeners();
    }
  }
    Future<void> fetchFavoritePosts() async {
    try {
      isLoading = true;
      notifyListeners();

      final fetchedPosts = await postService.getAllPosts();
      favoritePosts = fetchedPosts.where((p) => p.likes == true).toList();

      isLoading = false;
      notifyListeners();
    } catch (e) {
      errorMessage = 'Failed to load favorite posts: $e';
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> addPost({
    required String title,
    required String description,
    required String location,
    File? imageFile,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      await postService.addPost(
        title: title,
        description: description,
        location: location,
        imageFile: imageFile,
      );
      await fetchPosts();
      
    } catch (e) {
      errorMessage = 'Failed to add post: $e';
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> toggleFavorite(String postId) async {
    try {
      final postIndex = posts.indexWhere((post) => post.id == postId);
      if (postIndex == -1) return;

      final currentPost = posts[postIndex];
      final newFavoriteStatus = !currentPost.likes;

      await postService.toggleFavorite(postId, newFavoriteStatus);

      posts[postIndex].likes = newFavoriteStatus;
      notifyListeners();
    } catch (e) {
      errorMessage = 'Failed to toggle favorite: $e';
    }
  }

  Future<void> updatePost({
    required String id,
    required String newTitle,
    required String newDescription,
    required String newLocation,
  }) async {
    try {
      isLoading = true;
      notifyListeners();

      await postService.updatePost(id, newTitle, newDescription, newLocation);
      await fetchPosts();
      
    } catch (e) {
      errorMessage = 'Failed to update post: $e';
      isLoading = false;
      notifyListeners();
    }
  }

  Future<void> deletePost(String id) async {
    try {
      isLoading = true;
      notifyListeners();

      await postService.deletePost(id);
      await fetchPosts();
      
    } catch (e) {
      errorMessage = 'Failed to delete post: $e';
      isLoading = false;
      notifyListeners();
    }
  }

  void clearError() {
    errorMessage = '';
    notifyListeners();
  }
}