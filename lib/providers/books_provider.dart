import 'package:flutter/material.dart';
import '../models/book.dart';
import '../services/books_api.dart';

class BooksProvider with ChangeNotifier {
  List<Book> _books = [];
  List<Book> _favoriteBooks = [];
  List<Book> _readingBooks = [];
  bool _isLoading = false;
  String? _errorMessage;
  String _searchQuery = '';
  String _selectedCategory = 'All';

  List<Book> get books => _searchQuery.isEmpty && _selectedCategory == 'All'
      ? _books
      : _books.where((book) {
          final matchesSearch = book.title
                  .toLowerCase()
                  .contains(_searchQuery.toLowerCase()) ||
              book.author.toLowerCase().contains(_searchQuery.toLowerCase());
          final matchesCategory =
              _selectedCategory == 'All' || book.category == _selectedCategory;
          return matchesSearch && matchesCategory;
        }).toList();

  List<Book> get favoriteBooks => _favoriteBooks;
  List<Book> get readingBooks => _readingBooks;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;
  String get searchQuery => _searchQuery;
  String get selectedCategory => _selectedCategory;

  final BooksApi _booksApi = BooksApi();

  // Fetch Books
  Future<void> fetchBooks() async {
    _isLoading = true;
    

    try {
      _books = await _booksApi.getBooks();
      _favoriteBooks = _books.where((book) => book.isFavorite).toList();
      _readingBooks = _books.where((book) => book.isReading).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      _isLoading = false;
      notifyListeners();
    }
  }

  // Toggle Favorite
  void toggleFavorite(String bookId) {
    final index = _books.indexWhere((book) => book.id == bookId);
    if (index != -1) {
      _books[index] = _books[index].copyWith(
        isFavorite: !_books[index].isFavorite,
      );
      _favoriteBooks = _books.where((book) => book.isFavorite).toList();
      notifyListeners();
    }
  }

  // Toggle Reading
  void toggleReading(String bookId) {
    final index = _books.indexWhere((book) => book.id == bookId);
    if (index != -1) {
      _books[index] = _books[index].copyWith(
        isReading: !_books[index].isReading,
      );
      _readingBooks = _books.where((book) => book.isReading).toList();
      notifyListeners();
    }
  }

  // Search
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }

  // Filter by Category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  // Add Book
  Future<void> addBook(Book book) async {
    _books.add(book);
    notifyListeners();
  }

  // Get Book by ID
  Book? getBookById(String id) {
    try {
      return _books.firstWhere((book) => book.id == id);
    } catch (e) {
      return null;
    }
  }

  List<String> get categories {
    final cats = _books.map((book) => book.category).toSet().toList();
    cats.insert(0, 'All');
    return cats;
  }

  void updateBook(Book updatedBook) {}
}