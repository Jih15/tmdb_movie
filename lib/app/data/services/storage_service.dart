import 'dart:convert';

import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmdb_movie/app/data/models/user_model.dart';

class StorageService extends GetxService {
  static StorageService get to => Get.find();

  late SharedPreferences _prefs;

  static const _keyLoggedInUserId = 'logged_in_userId';
  static const _keyUsersPrefix = 'user_';

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    await _seedDummyAcc();
    return this;
  }

  // Dummy Acc
  Future<void> _seedDummyAcc() async{
    final dummyUsers = [
      UserModel(
        id: 'user_001',
        name: 'Zaqaul',
        email: 'zaqaul@example.com',
        password: 'zaqaul123',
        avatarUrl: 'https://i.pravatar.cc/150?u=zaqaul',
      ),
      UserModel(
        id: 'user_002',
        name: 'Fikri',
        email: 'fikri@example.com',
        password: 'fikri123',
        avatarUrl: 'https://i.pravatar.cc/150?u=fikri',
      ),
      UserModel(
        id: 'user_003',
        name: 'Aziz',
        email: 'aziz@example.com',
        password: 'aziz123',
        avatarUrl: 'https://i.pravatar.cc/150?u=aziz',
      ),
    ];

    for (final user in dummyUsers) {
      final existing = _prefs.getString('$_keyUsersPrefix${user.id}');
      if (existing == null){
        await saveUser(user);
      }
    }
  }

  // UserCrud
  Future<void> saveUser(UserModel user) async {
    await _prefs.setString(
      '$_keyUsersPrefix${user.id}',
      jsonEncode(user.toJson()),
    );
  }
 
  UserModel? getUserById(String id) {
    final raw = _prefs.getString('$_keyUsersPrefix$id');
    if (raw == null) return null;
    return UserModel.fromJson(jsonDecode(raw));
  }
 
  UserModel? getUserByEmail(String email) {
    final keys = _prefs.getKeys().where((k) => k.startsWith(_keyUsersPrefix));
    for (final key in keys) {
      final raw = _prefs.getString(key);
      if (raw == null) continue;
      final user = UserModel.fromJson(jsonDecode(raw));
      if (user.email.toLowerCase() == email.toLowerCase()) return user;
    }
    return null;
  }
  

  // Session
  Future<void> saveSession(String userId) async {
    await _prefs.setString(_keyLoggedInUserId, userId);
  }
 
  String? getSessionUserId() {
    return _prefs.getString(_keyLoggedInUserId);
  }
 
  Future<void> clearSession() async {
    await _prefs.remove(_keyLoggedInUserId);
  }
 
  bool get hasSession => _prefs.containsKey(_keyLoggedInUserId);


  // Wishlist
  Future<void> addToMovieWishlist(String userId, int movieId) async {
    final user = getUserById(userId);
    if (user == null) return;
    if (user.movieWishlist.contains(movieId)) return;
 
    final updated = user.copyWith(
      movieWishlist: [...user.movieWishlist, movieId],
    );
    await saveUser(updated);
  }
 
  Future<void> removeFromMovieWishlist(String userId, int movieId) async {
    final user = getUserById(userId);
    if (user == null) return;
 
    final updated = user.copyWith(
      movieWishlist: user.movieWishlist.where((id) => id != movieId).toList(),
    );
    await saveUser(updated);
  }
 
  Future<void> addToSeriesWishlist(String userId, int seriesId) async {
    final user = getUserById(userId);
    if (user == null) return;
    if (user.seriesWishlist.contains(seriesId)) return;
 
    final updated = user.copyWith(
      seriesWishlist: [...user.seriesWishlist, seriesId],
    );
    await saveUser(updated);
  }
 
  Future<void> removeFromSeriesWishlist(String userId, int seriesId) async {
    final user = getUserById(userId);
    if (user == null) return;
 
    final updated = user.copyWith(
      seriesWishlist:
          user.seriesWishlist.where((id) => id != seriesId).toList(),
    );
    await saveUser(updated);
  }
}
