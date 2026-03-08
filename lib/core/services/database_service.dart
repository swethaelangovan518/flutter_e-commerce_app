/// Web-compatible database service
/// This is a placeholder for web - no actual database operations
/// For mobile apps, you would implement sqflite here
class DatabaseService {
  
  factory DatabaseService() {
    _instance ??= DatabaseService._internal();
    return _instance!;
  }
  
  DatabaseService._internal();
  static DatabaseService? _instance;

  // Web doesn't need database initialization
  Future<void> init() async {
    // No-op for web
  }

  // Placeholder - not used on web
  Future<void> close() async {
    // No-op for web
  }
}