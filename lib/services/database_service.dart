import '../models/book.dart';
import '../models/user.dart';

class DatabaseService {
  // Simulasi database (gunakan SQLite atau Firebase untuk production)
  
  // Save User Data
  Future<void> saveUserData(User user) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Simpan ke database lokal
  }

  // Get User Data
  Future<User?> getUserData(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Ambil dari database lokal
    return null;
  }

  // Save Book
  Future<void> saveBook(Book book) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Simpan ke database lokal
  }

  // Update Book
  Future<void> updateBook(Book book) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Update di database lokal
  }

  // Delete Book
  Future<void> deleteBook(String bookId) async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Hapus dari database lokal
  }

  // Get Favorite Books
  Future<List<Book>> getFavoriteBooks(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Ambil dari database lokal
    return [];
  }

  // Get Reading Books
  Future<List<Book>> getReadingBooks(String userId) async {
    await Future.delayed(const Duration(milliseconds: 500));
    // Ambil dari database lokal
    return [];
  }

  // Clear All Data
  Future<void> clearAllData() async {
    await Future.delayed(const Duration(milliseconds: 300));
    // Hapus semua data lokal
  }
}