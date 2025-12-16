class User {
  final String id;
  final String name;
  final String email;
  final String? photoUrl;
  final int booksRead;
  final int currentlyReading;
  final DateTime joinedDate;

  User({
    required this.id,
    required this.name,
    required this.email,
    this.photoUrl,
    this.booksRead = 0,
    this.currentlyReading = 0,
    DateTime? joinedDate,
  }) : joinedDate = joinedDate ?? DateTime.now();

  User copyWith({
    String? id,
    String? name,
    String? email,
    String? photoUrl,
    int? booksRead,
    int? currentlyReading,
    DateTime? joinedDate,
  }) {
    return User(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      photoUrl: photoUrl ?? this.photoUrl,
      booksRead: booksRead ?? this.booksRead,
      currentlyReading: currentlyReading ?? this.currentlyReading,
      joinedDate: joinedDate ?? this.joinedDate,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'photoUrl': photoUrl,
      'booksRead': booksRead,
      'currentlyReading': currentlyReading,
      'joinedDate': joinedDate.toIso8601String(),
    };
  }

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      photoUrl: json['photoUrl'],
      booksRead: json['booksRead'] ?? 0,
      currentlyReading: json['currentlyReading'] ?? 0,
      joinedDate: DateTime.parse(json['joinedDate']),
    );
  }
}