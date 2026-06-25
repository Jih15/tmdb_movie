class MovieDetailModel {
  final int id;
  final String title;
  final String overview;
  final String? posterPath;
  final String? backdropPath;
  final double voteAverage;
  final String? releaseDate;
  final int runtime;
  final String status;
  final String originalLanguage;
  final double budget;
  final double revenue;
  final List<String> genres;

  MovieDetailModel({
    required this.id,
    required this.title,
    required this.overview,
    this.posterPath,
    this.backdropPath,
    required this.voteAverage,
    this.releaseDate,
    this.runtime = 0,
    this.status = '',
    this.originalLanguage = '',
    this.budget = 0,
    this.revenue = 0,
    this.genres = const [],
  });

  factory MovieDetailModel.fromJson(Map<String, dynamic> json) {
    return MovieDetailModel(
      id: json['id'] ?? 0,
      title: json['title'] ?? json['name'] ?? '',
      overview: json['overview'] ?? '',
      posterPath: json['poster_path'],
      backdropPath: json['backdrop_path'],
      voteAverage: (json['vote_average'] ?? 0).toDouble(),
      releaseDate: json['release_date'] ?? json['first_air_date'],
      runtime: json['runtime'] ?? 0,
      status: json['status'] ?? '',
      originalLanguage: json['original_language'] ?? '',
      budget: (json['budget'] ?? 0).toDouble(),
      revenue: (json['revenue'] ?? 0).toDouble(),
      genres: (json['genres'] as List? ?? [])
          .map((g) => g['name'].toString())
          .toList(),
    );
  }

  String get posterUrl =>
      posterPath != null ? 'https://image.tmdb.org/t/p/w500$posterPath' : '';
  String get backdropUrl => backdropPath != null
      ? 'https://image.tmdb.org/t/p/w780$backdropPath'
      : '';
  String get votePercent => '${(voteAverage * 10).toInt()}%';
  String get year => releaseDate != null && releaseDate!.length >= 4
      ? releaseDate!.substring(0, 4)
      : '';
  String get runtimeLabel {
    if (runtime == 0) return '-';
    final h = runtime ~/ 60;
    final m = runtime % 60;
    return '$h jam $m menit';
  }

  String _formatMoney(double v) {
    if (v == 0) return '-';
    final s = v.toInt().toString();
    final buf = StringBuffer();
    for (int i = 0; i < s.length; i++) {
      if (i > 0 && (s.length - i) % 3 == 0) buf.write(',');
      buf.write(s[i]);
    }
    return '\$${buf.toString()}.00';
  }

  String get budgetLabel => _formatMoney(budget);
  String get revenueLabel => _formatMoney(revenue);
}

class CastModel {
  final int id;
  final String name;
  final String character;
  final String? profilePath;

  CastModel({
    required this.id,
    required this.name,
    required this.character,
    this.profilePath,
  });

  factory CastModel.fromJson(Map<String, dynamic> json) {
    return CastModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      character: json['character'] ?? '',
      profilePath: json['profile_path'],
    );
  }

  String get profileUrl =>
      profilePath != null ? 'https://image.tmdb.org/t/p/w185$profilePath' : '';
}

class CrewModel {
  final int id;
  final String name;
  final String job;

  CrewModel({required this.id, required this.name, required this.job});

  factory CrewModel.fromJson(Map<String, dynamic> json) {
    return CrewModel(
      id: json['id'] ?? 0,
      name: json['name'] ?? '',
      job: json['job'] ?? '',
    );
  }
}

class ReviewModel {
  final String author;
  final String content;
  final double rating;
  final String createdAt;

  ReviewModel({
    required this.author,
    required this.content,
    required this.rating,
    required this.createdAt,
  });

  factory ReviewModel.fromJson(Map<String, dynamic> json) {
    final rating = json['author_details']?['rating'];
    return ReviewModel(
      author: json['author'] ?? '',
      content: json['content'] ?? '',
      rating: (rating ?? 0).toDouble(),
      createdAt: (json['created_at'] ?? '').toString(),
    );
  }

  String get dateLabel {
    try {
      final d = DateTime.parse(createdAt);
      const months = [
        'Jan',
        'Feb',
        'Mar',
        'Apr',
        'Mei',
        'Jun',
        'Jul',
        'Agu',
        'Sep',
        'Okt',
        'Nov',
        'Des',
      ];
      return '${d.day} ${months[d.month - 1]} ${d.year}';
    } catch (_) {
      return '';
    }
  }
}
