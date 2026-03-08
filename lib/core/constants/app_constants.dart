class AppConstants {
  // Supabase Configuration
  static const String supabaseUrl = 'https://ityfmuvnsmuybxcavotu.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6Iml0eWZtdXZuc211eWJ4Y2F2b3R1Iiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk4MzE1MDcsImV4cCI6MjA4NTQwNzUwN30.DyCttKLSzCpQNtIJHqmS4Kplitn4RDGgiOsz9lnxYDY';
  
  // App Info
  static const String appName = 'E-Commerce App';
  static const String appVersion = '1.0.0';
  
  // Storage Keys
  static const String keyIsLoggedIn = 'is_logged_in';
  static const String keyUserRole = 'user_role';
  static const String keyUserId = 'user_id';
  static const String keyUserEmail = 'user_email';
  static const String keyThemeMode = 'theme_mode';
  
  // Database
  static const String dbName = 'ecommerce.db';
  static const int dbVersion = 1;
  
  // Tables
  static const String tableProducts = 'products';
  static const String tableCartItems = 'cart_items';
  
  // Pagination
  static const int productsPerPage = 20;
  
  // Timeouts
  static const Duration connectionTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  
  // User Roles
  static const String roleCustomer = 'customer';
  static const String roleAdmin = 'admin';
  
  // Error Messages
  static const String genericErrorMessage = 'Something went wrong. Please try again.';
  static const String networkErrorMessage = 'No internet connection. Please check your network.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String authErrorMessage = 'Authentication failed. Please check your credentials.';
  
  // Success Messages
  static const String loginSuccessMessage = 'Login successful!';
  static const String registerSuccessMessage = 'Registration successful!';
  static const String productAddedMessage = 'Product added successfully!';
  static const String productUpdatedMessage = 'Product updated successfully!';
  static const String productDeletedMessage = 'Product deleted successfully!';
  static const String addedToCartMessage = 'Added to cart!';
  static const String removedFromCartMessage = 'Removed from cart';
  static const String cartUpdatedMessage = 'Cart updated';
  
  // Validation
  static const int minPasswordLength = 6;
  static const int maxProductNameLength = 100;
  static const int maxDescriptionLength = 500;
  
  // Regex Patterns
  static final RegExp emailRegex = RegExp(
    r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
  );
}