class AppConstants {
  // App Info
  static const String appName = 'Digital Library';
  static const String appVersion = '1.0.0';
  
  // API Endpoints (ganti dengan URL API real)
  static const String baseUrl = 'https://api.example.com';
  static const String loginEndpoint = '$baseUrl/auth/login';
  static const String registerEndpoint = '$baseUrl/auth/register';
  static const String booksEndpoint = '$baseUrl/books';
  
  // Storage Keys
  static const String userTokenKey = 'user_token';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'theme_mode';
  static const String favoriteBooksKey = 'favorite_books';
  static const String readingBooksKey = 'reading_books';
  
  // Animation Durations
  static const Duration shortDuration = Duration(milliseconds: 200);
  static const Duration mediumDuration = Duration(milliseconds: 400);
  static const Duration longDuration = Duration(milliseconds: 600);
  
  // Sizes
  static const double borderRadius = 12.0;
  static const double cardElevation = 2.0;
  static const double iconSize = 24.0;
  static const double avatarSize = 48.0;
  
  // Padding
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  
  // Book Categories
  static const List<String> bookCategories = [
    'All',
    'Classic',
    'Science Fiction',
    'Fantasy',
    'Romance',
    'Mystery',
    'Thriller',
    'Biography',
    'History',
    'Philosophy',
  ];
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxNameLength = 50;
  
  // Messages
  static const String networkErrorMessage = 'Network error. Please check your connection.';
  static const String unknownErrorMessage = 'An unknown error occurred.';
  static const String successMessage = 'Operation successful!';
}