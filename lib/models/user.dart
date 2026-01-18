class User {
  final String id;
  final String name;
  final String gender; // 'Homme' ou 'Femme'
  final String email;
  final String profileImage;
  final DateTime createdAt;
  final Map<String, dynamic> preferences;
  final List<String> favoriteCases;

  User({
    required this.id,
    required this.name,
    required this.gender,
    required this.email,
    this.profileImage = '',
    required this.createdAt,
    this.preferences = const {},
    this.favoriteCases = const [],
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      gender: json['gender'] ?? '',
      email: json['email'] ?? '',
      profileImage: json['profileImage'] ?? '',
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      preferences: Map<String, dynamic>.from(json['preferences'] ?? {}),
      favoriteCases: List<String>.from(json['favoriteCases'] ?? []),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'gender': gender,
      'email': email,
      'profileImage': profileImage,
      'createdAt': createdAt.toIso8601String(),
      'preferences': preferences,
      'favoriteCases': favoriteCases,
    };
  }

  User copyWith({
    String? id,
    String? name,
    String? gender,
    String? email,
    String? profileImage,
    DateTime? createdAt,
    Map<String, dynamic>? preferences,
    List<String>? favoriteCases,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      gender: gender ?? this.gender,
      email: email ?? this.email,
      profileImage: profileImage ?? this.profileImage,
      createdAt: createdAt ?? this.createdAt,
      preferences: preferences ?? this.preferences,
      favoriteCases: favoriteCases ?? this.favoriteCases,
    );
  }
}
