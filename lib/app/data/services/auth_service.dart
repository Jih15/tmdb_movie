import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/user_model.dart';
import 'package:tmdb_movie/app/data/services/storage_service.dart';

class AuthService extends GetxService {
  static AuthService get to => Get.find();

  final Rx<UserModel?> currentUser = Rx<UserModel?>(null);

  bool get isLoggedIn => currentUser.value != null;

  Future<AuthService> init() async {
    final userId = StorageService.to.getSessionUserId();
    if (userId != null) {
      currentUser.value = StorageService.to.getUserById(userId);
    }
    return this;
  }

  Future<String?> login(String email, String password) async {
    await Future.delayed(const Duration(milliseconds: 800));

    final user = StorageService.to.getUserByEmail(email);

    if (user == null) {
      return 'Email tidak terdaftar!';
    }

    if (user.password != password) {
      return 'Password Salah!';
    }

    await StorageService.to.saveSession(user.id);
    currentUser.value = user;
    return null;
  }

  Future<void> logout() async {
    await StorageService.to.clearSession();
    currentUser.value = null;
  }

  void refreshCurrentUser() {
    final userId = currentUser.value?.id;
    if (userId == null) return;
    currentUser.value = StorageService.to.getUserById(userId);
  }

  // Wishlist
  bool isMovieInWishlist(int movieId) {
    return currentUser.value?.movieWishlist.contains(movieId) ?? false;
  }
 
  bool isSeriesInWishlist(int seriesId) {
    return currentUser.value?.seriesWishlist.contains(seriesId) ?? false;
  }
 
  Future<void> toggleMovieWishlist(int movieId) async {
    final userId = currentUser.value?.id;
    if (userId == null) return;
 
    if (isMovieInWishlist(movieId)) {
      await StorageService.to.removeFromMovieWishlist(userId, movieId);
    } else {
      await StorageService.to.addToMovieWishlist(userId, movieId);
    }
    refreshCurrentUser();
  }
 
  Future<void> toggleSeriesWishlist(int seriesId) async {
    final userId = currentUser.value?.id;
    if (userId == null) return;
 
    if (isSeriesInWishlist(seriesId)) {
      await StorageService.to.removeFromSeriesWishlist(userId, seriesId);
    } else {
      await StorageService.to.addToSeriesWishlist(userId, seriesId);
    }
    refreshCurrentUser();
  }
}
