import '../models/user.dart';

class AuthService {
  // Simulasi login (gunakan API real untuk production)
  Future<User> login(String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    // Demo: accept any email/password
    if (email.isNotEmpty && password.isNotEmpty) {
      return User(
        id: '1',
        name: 'John Doe',
        email: email,
        photoUrl: 'https://i.pravatar.cc/300?img=12',
        booksRead: 24,
        currentlyReading: 3,
      );
    } else {
      throw Exception('Invalid email or password');
    }
  }

  // Simulasi register
  Future<User> register(String name, String email, String password) async {
    await Future.delayed(const Duration(seconds: 2));

    if (name.isNotEmpty && email.isNotEmpty && password.length >= 6) {
      return User(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        name: name,
        email: email,
        photoUrl: 'https://i.pravatar.cc/300?img=12',
        booksRead: 0,
        currentlyReading: 0,
      );
    } else {
      throw Exception('Invalid registration data');
    }
  }

  // Logout
  Future<void> logout() async {
    await Future.delayed(const Duration(milliseconds: 500));
  }
}