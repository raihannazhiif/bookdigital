class StorageService {
  // Simulasi penyimpanan lokal (gunakan shared_preferences untuk production)
  
  final Map<String, dynamic> _storage = {};

  // Save String
  Future<void> saveString(String key, String value) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage[key] = value;
  }

  // Get String
  Future<String?> getString(String key) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _storage[key] as String?;
  }

  // Save Bool
  Future<void> saveBool(String key, bool value) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage[key] = value;
  }

  // Get Bool
  Future<bool?> getBool(String key) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _storage[key] as bool?;
  }

  // Save Int
  Future<void> saveInt(String key, int value) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage[key] = value;
  }

  // Get Int
  Future<int?> getInt(String key) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _storage[key] as int?;
  }

  // Remove
  Future<void> remove(String key) async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage.remove(key);
  }

  // Clear All
  Future<void> clearAll() async {
    await Future.delayed(const Duration(milliseconds: 100));
    _storage.clear();
  }

  // Check if key exists
  Future<bool> containsKey(String key) async {
    await Future.delayed(const Duration(milliseconds: 100));
    return _storage.containsKey(key);
  }
}