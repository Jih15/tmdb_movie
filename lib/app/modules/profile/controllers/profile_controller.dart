import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/user_model.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';

class ProfileController extends GetxController {
  final _auth = AuthService.to;

  UserModel? get user => _auth.currentUser.value;

  String get name => user?.name ?? 'Guest';
  String get email => user?.email ?? '-';
  String get avatarUrl => user?.avatarUrl ?? '';

  int get totalWishlist =>
      (user?.movieWishlist.length ?? 0) + (user?.seriesWishlist.length ?? 0);

  Future<void> logout() async {
    await _auth.logout();
  }
}