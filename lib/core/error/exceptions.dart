/// Base exception class
class AppException implements Exception {
  
  AppException(this.message, [this.code]);
  final String message;
  final String? code;
  
  @override
  String toString() => 'AppException: $message${code != null ? ' (Code: $code)' : ''}';
}

/// Server exception
class ServerException extends AppException {
  ServerException([super.message = 'Server error occurred', super.code]);
}

/// Network exception
class NetworkException extends AppException {
  NetworkException([super.message = 'No internet connection']);
}

/// Cache exception
class CacheException extends AppException {
  CacheException([super.message = 'Cache error occurred']);
}

/// Authentication exception
class AuthException extends AppException {
  AuthException([super.message = 'Authentication failed', super.code]);
}

/// Validation exception
class ValidationException extends AppException {
  ValidationException([super.message = 'Validation error']);
}