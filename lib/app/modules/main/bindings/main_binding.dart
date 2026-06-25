import 'package:get/get.dart';
import 'package:tmdb_movie/app/modules/home/controllers/home_controller.dart';
import 'package:tmdb_movie/app/modules/profile/controllers/profile_controller.dart';
import 'package:tmdb_movie/app/modules/watchlist/controllers/watchlist_controller.dart';

import '../controllers/main_controller.dart';

class MainBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MainController>(() => MainController());
    Get.lazyPut<HomeController>(() => HomeController());
    Get.lazyPut<ProfileController>(() => ProfileController());
    Get.lazyPut<WatchlistController>(() => WatchlistController());
  }
}
