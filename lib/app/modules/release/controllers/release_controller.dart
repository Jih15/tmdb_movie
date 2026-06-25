import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

class ReleaseController extends GetxController {
  final _tmdb = TmdbService.to;

  final selectedFilter = 0.obs;
  final filters = ['Semua', 'Film', 'Serial TV'];

  final movies = <MovieModel>[].obs;
  final tvShows = <MovieModel>[].obs;
  final isLoading = true.obs;

  // Daftar yang ditampilkan berdasarkan filter aktif
  List<MovieModel> get displayedItems {
    switch (selectedFilter.value) {
      case 1:
        return movies;
      case 2:
        return tvShows;
      default:
        return [...movies, ...tvShows];
    }
  }

  @override
  void onInit() {
    super.onInit();
    fetchAll();
  }

  void changeFilter(int index) => selectedFilter.value = index;

  Future<void> fetchAll() async {
    isLoading.value = true;
    final results = await Future.wait([
      _tmdb.getNowPlaying(),
      _tmdb.getOnTheAirTv(),
    ]);
    movies.value = results[0];
    tvShows.value = results[1];
    isLoading.value = false;
  }
}