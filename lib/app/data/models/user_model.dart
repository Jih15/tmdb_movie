class UserModel {
  final String id;
  final String name;
  final String email;
  final String password;
  final String avatarUrl;
  final List<int> movieWishlist;
  final List<int> seriesWishlist;

  UserModel({
    required this.id,
    required this.name,
    required this.email,
    required this.password,
    required this.avatarUrl,
    this.movieWishlist = const [],
    this.seriesWishlist = const [],  
  });

  UserModel copyWith({
    String? id,
    String? name,
    String? email,
    String? password,
    String? avatarUrl,
    List<int>? movieWishlist,
    List<int>? seriesWishlist,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      password: password ?? this.password,
      avatarUrl: avatarUrl ?? this.avatarUrl,
      movieWishlist: movieWishlist ?? this.movieWishlist,
      seriesWishlist: seriesWishlist ?? this.seriesWishlist,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'password': password,
      'avatarUrl': avatarUrl,
      'movieWishlist': movieWishlist,
      'seriesWishlist': seriesWishlist,
    };
  }
 
  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      id: json['id'] as String,
      name: json['name'] as String,
      email: json['email'] as String,
      password: json['password'] as String,
      avatarUrl: json['avatarUrl'] as String,
      movieWishlist: List<int>.from(json['movieWishlist'] ?? []),
      seriesWishlist: List<int>.from(json['seriesWishlist'] ?? []),
    );
  }
}
