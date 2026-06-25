import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

class TrendingController extends GetxController {
  final _tmdb = TmdbService.to;

  final selectedFilter = 0.obs;
  final filters = ['Semua', 'Film', 'Serial TV'];

  final _allMovies = <MovieModel>[];
  final _allTv = <MovieModel>[];

  final displayedItems = <MovieModel>[].obs;
  final isLoading = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchData();
    ever(selectedFilter, (_) => _applyFilter());
  }

  Future<void> fetchData() async {
    isLoading.value = true;

    final results = await Future.wait([
      _tmdb.getTrending(timeWindow: 'day', mediaType: 'movie'),
      _tmdb.getTrending(timeWindow: 'day', mediaType: 'tv'),
    ]);

    _allMovies
      ..clear()
      ..addAll(results[0]);
    _allTv
      ..clear()
      ..addAll(results[1]);

    _applyFilter();
    isLoading.value = false;
  }

  void _applyFilter() {
    switch (selectedFilter.value) {
      case 1:
        displayedItems.value = _allMovies;
        break;
      case 2:
        displayedItems.value = _allTv;
        break;
      default:
        final merged = <MovieModel>[];
        final len =
            _allMovies.length > _allTv.length ? _allMovies.length : _allTv.length;
        for (int i = 0; i < len; i++) {
          if (i < _allMovies.length) merged.add(_allMovies[i]);
          if (i < _allTv.length) merged.add(_allTv[i]);
        }
        displayedItems.value = merged;
    }
  }

  Future<void> refresh() async {
    await fetchData();
  }

  void changeFilter(int index) => selectedFilter.value = index;
}