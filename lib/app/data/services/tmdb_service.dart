import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:tmdb_movie/app/data/models/movie_detail_model.dart';
import '../models/movie_model.dart';

class TmdbService extends GetxService {
  static TmdbService get to => Get.find();

  static const _baseUrl = 'https://api.themoviedb.org/3';
  static const _bearerToken =
      'eyJhbGciOiJIUzI1NiJ9.eyJhdWQiOiJlMTcxNzExZDBkYWNkMmYxNTM4YTg5OGFiMGYyOTcwYiIsIm5iZiI6MTc4MTk0ODA2NC4zMDQ5OTk4LCJzdWIiOiI2YTM2NWVhMDZhN2UzMjdlMDc2MjRmZjkiLCJzY29wZXMiOlsiYXBpX3JlYWQiXSwidmVyc2lvbiI6MX0.QeNiN4z_5o2f3dnVdBAf9y0niN_uaQNPqMgiqnB9APQ';

  Map<String, String> get _headers => {
        'Authorization': 'Bearer $_bearerToken',
        'Content-Type': 'application/json',
      };

  Future<TmdbService> init() async {
    return this;
  }

  Future<List<MovieModel>> getTrending({
    String timeWindow = 'day',
    String mediaType = 'all', 
  }) async {
    try {
      final res = await http.get(
        Uri.parse(
            '$_baseUrl/trending/$mediaType/$timeWindow?language=id-ID'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['results'] as List)
            .map((e) => MovieModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print('getTrending error: $e');
    }
    return [];
  }

  Future<List<MovieModel>> getNowPlaying() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/movie/now_playing?language=id-ID&region=ID'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['results'] as List)
            .map((e) => MovieModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print('getNowPlaying error: $e');
    }
    return [];
  }

  Future<List<MovieModel>> getTopRated() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/movie/top_rated?language=id-ID'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['results'] as List)
            .map((e) => MovieModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print('getTopRated error: $e');
    }
    return [];
  }

  Future<List<GenreModel>> getGenres() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/genre/movie/list?language=id'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['genres'] as List)
            .map((e) => GenreModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print('getGenres error: $e');
    }
    return [];
  }

  Future<List<MovieModel>> getOnTheAirTv() async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/tv/on_the_air?language=id-ID'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['results'] as List)
            .map((e) => MovieModel.fromJson(e))
            .toList();
      }
    } catch (e) {
      print('getOnTheAirTv error: $e');
    }
    return [];
  }

  Future<MovieDetailModel?> getMovieDetail(int id, {String mediaType = 'movie'}) async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/$mediaType/$id?language=id-ID'),
        headers: _headers,
      );
        if (res.statusCode == 200) {
          return MovieDetailModel.fromJson(jsonDecode(res.body));
        } else {
          print('getMovieDetail failed: ${res.statusCode} ${res.body}');
        }
    } catch (e) {
      print('getMovieDetail error: $e');
    }
    return null;
  }

  Future<Map<String, List>> getCredits(int id, {String mediaType = 'movie'}) async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/$mediaType/$id/credits?language=id-ID'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return {
          'cast': (data['cast'] as List).map((e) => CastModel.fromJson(e)).toList(),
          'crew': (data['crew'] as List).map((e) => CrewModel.fromJson(e)).toList(),
        };
      }
    } catch (e) {
      print('getCredits error: $e');
    }
    return {'cast': [], 'crew': []};
  }

  Future<List<ReviewModel>> getReviews(int id, {String mediaType = 'movie'}) async {
    try {
      final res = await http.get(
        Uri.parse('$_baseUrl/$mediaType/$id/reviews?language=en-US'),
        headers: _headers,
      );
      if (res.statusCode == 200) {
        final data = jsonDecode(res.body);
        return (data['results'] as List).map((e) => ReviewModel.fromJson(e)).toList();
      }
    } catch (e) {
      print('getReviews error: $e');
    }
    return [];
  }

Future<List<MovieModel>> getMoviesByIds(List<int> ids) async {
  final results = await Future.wait(
    ids.map((id) => getMovieAsMovieModel(id, mediaType: 'movie')),
  );
  return results.whereType<MovieModel>().toList();
}

Future<List<MovieModel>> getSeriesByIds(List<int> ids) async {
  final results = await Future.wait(
    ids.map((id) => getMovieAsMovieModel(id, mediaType: 'tv')),
  );
  return results.whereType<MovieModel>().toList();
}

Future<MovieModel?> getMovieAsMovieModel(int id, {String mediaType = 'movie'}) async {
  try {
    final res = await http.get(
      Uri.parse('$_baseUrl/$mediaType/$id?language=id-ID'),
      headers: _headers,
    );
    if (res.statusCode == 200) {
      final json = jsonDecode(res.body);
      json['media_type'] = mediaType; 
      return MovieModel.fromJson(json);
    }
  } catch (e) {
    print('getMovieAsMovieModel error: $e');
  }
    return null;
  }
}