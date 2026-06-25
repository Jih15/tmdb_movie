import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_model.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

class HomeController extends GetxController {
  final _tmdb = TmdbService.to;

  static const int _previewCarousel = 5;
  static const int _previewList = 6;

  final trendingMovies = <MovieModel>[].obs;
  final nowPlayingMovies = <MovieModel>[].obs;
  final topRatedMovies = <MovieModel>[].obs;
  final genres = <GenreModel>[].obs;

  final isLoadingTrending = true.obs;
  final isLoadingNowPlaying = true.obs;
  final isLoadingTopRated = true.obs;
  final isLoadingGenres = true.obs;

  @override
  void onInit() {
    super.onInit();
    fetchAll();
  }

  Future<void> fetchAll() async {
    await Future.wait([
      fetchTrending(),
      fetchNowPlaying(),
      fetchTopRated(),
      fetchGenres(),
    ]);
  }

  Future<void> fetchTrending() async {
    isLoadingTrending.value = true;
    final result = await _tmdb.getTrending();
    trendingMovies.value = result.take(_previewCarousel).toList();
    isLoadingTrending.value = false;
  }

  Future<void> fetchNowPlaying() async {
    isLoadingNowPlaying.value = true;
    final result = await _tmdb.getNowPlaying();
    nowPlayingMovies.value = result.take(_previewList).toList();
    isLoadingNowPlaying.value = false;
  }

  Future<void> fetchTopRated() async {
    isLoadingTopRated.value = true;
    final result = await _tmdb.getTopRated();
    topRatedMovies.value = result.take(_previewCarousel).toList();
    isLoadingTopRated.value = false;
  }

  Future<void> fetchGenres() async {
    isLoadingGenres.value = true;
    genres.value = await _tmdb.getGenres();
    isLoadingGenres.value = false;
  }
}