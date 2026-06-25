import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

class WatchlistController extends GetxController {
  final _tmdb = TmdbService.to;
  final _auth = AuthService.to;

  final selectedFilter = 0.obs;
  final filters = ['Semua', 'Film', 'Serial TV'];

  final movieWishlist = <MovieModel>[].obs;
  final seriesWishlist = <MovieModel>[].obs;
  final isLoading = true.obs;

  List<MovieModel> get displayedItems {
    switch (selectedFilter.value) {
      case 1:
        return movieWishlist;
      case 2:
        return seriesWishlist;
      default:
        return [...movieWishlist, ...seriesWishlist];
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchWishlist();
    // refetch tiap kali currentUser berubah (misal habis toggle wishlist di detail)
    _auth.currentUser.listen((_) => fetchWishlist());
  }

  Future<void> fetchWishlist() async {
    isLoading.value = true;

    final movieIds = _auth.currentUser.value?.movieWishlist ?? [];
    final seriesIds = _auth.currentUser.value?.seriesWishlist ?? [];

    final results = await Future.wait([
      _tmdb.getMoviesByIds(movieIds),
      _tmdb.getSeriesByIds(seriesIds),
    ]);

    movieWishlist.value = results[0];
    seriesWishlist.value = results[1];
    isLoading.value = false;
  }

  void changeFilter(int index) => selectedFilter.value = index;

  Future<void> removeFromWishlist(MovieModel movie) async {
    if (movie.mediaType == 'tv') {
      await _auth.toggleSeriesWishlist(movie.id);
    } else {
      await _auth.toggleMovieWishlist(movie.id);
    }
    fetchWishlist();
  }
}