import 'package:flutter/foundation.dart';
import 'package:travel_app_demo/model/travel_post.dart';
import 'package:travel_app_demo/service/supabase_service.dart';

class SearchsController with ChangeNotifier {
  final TravelPostService _postService = TravelPostService();
  List<TravelPost> allPosts = [];
  List<TravelPost> filteredPosts = [];
  bool isLoading = false;

  Future<void> fetchAllPosts() async {
    isLoading = true;
    notifyListeners();

    allPosts = await _postService.getAllPosts();
    filteredPosts = allPosts;

    isLoading = false;
    notifyListeners();
  }

  void searchPosts(String query) {
    if (query.isEmpty) {
      filteredPosts = allPosts;
    } else {
      filteredPosts = allPosts.where((post) {
        final title = post.title.toLowerCase();
        final location = post.location.toLowerCase();
        final description = post.description.toLowerCase();
        final input = query.toLowerCase();

        return title.contains(input) ||
            location.contains(input) ||
            description.contains(input);
      }).toList();
    }
    notifyListeners();
  }
}
