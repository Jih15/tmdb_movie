import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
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
}