import 'package:get/get.dart';
import 'package:tmdb_movie/app/data/models/movie_detail_model.dart';
import 'package:tmdb_movie/app/data/services/auth_service.dart';
import 'package:tmdb_movie/app/data/services/tmdb_service.dart';

class DetailController extends GetxController {
  final _tmdb = TmdbService.to;
  final _auth = AuthService.to;

  late int movieId;
  late String mediaType;

  final movie = Rx<MovieDetailModel?>(null);
  final cast = <CastModel>[].obs;
  final crew = <CrewModel>[].obs;
  final reviews = <ReviewModel>[].obs;
  final isLoading = true.obs;

  bool get isWishlisted => mediaType == 'tv'
      ? _auth.isSeriesInWishlist(movieId)
      : _auth.isMovieInWishlist(movieId);

  @override
  void onInit() {
    super.onInit();
    final args = Get.arguments;
    movieId = args is Map ? (args['id'] ?? 0) : (args ?? 0);
    mediaType = args is Map ? (args['mediaType'] ?? 'movie') : 'movie';
    fetchDetail();
  }

  Future<void> fetchDetail() async {
    isLoading.value = true;

    final results = await Future.wait([
      _tmdb.getMovieDetail(movieId, mediaType: mediaType),
      _tmdb.getCredits(movieId, mediaType: mediaType),
      _tmdb.getReviews(movieId, mediaType: mediaType),
    ]);

    movie.value = results[0] as MovieDetailModel?;
    final creditsMap = results[1] as Map<String, List>;
    cast.value = (creditsMap['cast'] as List).cast<CastModel>();
    crew.value = (creditsMap['crew'] as List).cast<CrewModel>();
    reviews.value = results[2] as List<ReviewModel>;

    isLoading.value = false;
  }

  Future<void> toggleWishlist() async {
    if (mediaType == 'tv') {
      await _auth.toggleSeriesWishlist(movieId);
    } else {
      await _auth.toggleMovieWishlist(movieId);
    }
  }

  /// Director/Writer/dll yang ditampilkan di bagian "Gambaran Umum"
  List<CrewModel> get keyCrew {
    const priority = ['Director', 'Writer', 'Screenplay', 'Story', 'Characters'];
    return crew.where((c) => priority.contains(c.job)).take(6).toList();
  }
}