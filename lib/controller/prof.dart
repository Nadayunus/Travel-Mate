import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:travel_app_demo/model/auth_fire_model.dart';
import 'package:travel_app_demo/service/auth_fire_serv.dart';
import 'package:travel_app_demo/service/supabase_service.dart';

class ProfileController with ChangeNotifier {
  final AuthService authService = AuthService();
  final TravelPostService travelService = TravelPostService();

  AuthModel? currentUser;
  String? profileImageUrl;
  bool isUploading = false;
  bool isDarkMode = false;

  Future<void> loadUserData() async {
    final user = await authService.getCurrentUser();
    if (user != null) {
      currentUser = user;
      notifyListeners();
      await _loadProfileImage();
    }
  }

  Future<void> _loadProfileImage() async {
    if (currentUser?.id == null) return;
    try {
      final imageUrl = await travelService.getProfileImageUrl(currentUser!.id!);
      profileImageUrl = imageUrl;
      notifyListeners();
    } catch (_) {
     
    }
  }

  Future<void> uploadProfileImage(File imageFile) async {
    if (currentUser?.id == null) return;

    isUploading = true;
    notifyListeners();

    try {
      final imageUrl = await travelService.uploadProfileImage(
        currentUser!.id!,
        imageFile,
      );
      profileImageUrl = imageUrl;
    } catch (_) {
    } finally {
      isUploading = false;
      notifyListeners();
    }
  }

  Future<void> logout() async {
    await authService.logout();
  }

  void toggleDarkMode() {
    isDarkMode = !isDarkMode;
    notifyListeners();
  }
}
