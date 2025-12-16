class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String coverUrl;
  final String category;
  final double rating;
  final int pages;
  final String publishYear;
  final bool isFavorite;
  final bool isReading;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.coverUrl,
    required this.category,
    this.rating = 0.0,
    this.pages = 0,
    this.publishYear = '',
    this.isFavorite = false,
    this.isReading = false,
  });

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? description,
    String? coverUrl,
    String? category,
    double? rating,
    int? pages,
    String? publishYear,
    bool? isFavorite,
    bool? isReading,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      description: description ?? this.description,
      coverUrl: coverUrl ?? this.coverUrl,
      category: category ?? this.category,
      rating: rating ?? this.rating,
      pages: pages ?? this.pages,
      publishYear: publishYear ?? this.publishYear,
      isFavorite: isFavorite ?? this.isFavorite,
      isReading: isReading ?? this.isReading,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'coverUrl': coverUrl,
      'category': category,
      'rating': rating,
      'pages': pages,
      'publishYear': publishYear,
      'isFavorite': isFavorite,
      'isReading': isReading,
    };
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'],
      title: json['title'],
      author: json['author'],
      description: json['description'],
      coverUrl: json['coverUrl'],
      category: json['category'],
      rating: json['rating']?.toDouble() ?? 0.0,
      pages: json['pages'] ?? 0,
      publishYear: json['publishYear'] ?? '',
      isFavorite: json['isFavorite'] ?? false,
      isReading: json['isReading'] ?? false,
    );
  }
}