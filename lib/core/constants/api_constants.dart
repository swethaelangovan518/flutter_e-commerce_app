class ApiConstants {
  // Supabase Tables
  static const String tableProfiles = 'profiles';
  static const String tableProducts = 'products';
  static const String tableCartItems = 'cart_items';
  static const String tableOrders = 'orders';
  static const String tableOrderItems = 'order_items';
  
  static const String supabaseUrl = 'https://pgqpshnqtzjwucmdssdd.supabase.co';
  static const String supabaseAnonKey = 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6InBncXBzaG5xdHpqd3VjbWRzc2RkIiwicm9sZSI6ImFub24iLCJpYXQiOjE3Njk2MTQzNjIsImV4cCI6MjA4NTE5MDM2Mn0.shxPoXo2iRakv9R7Atq43dK8b9565Rh16swKKuGTd8Q';
  // API Endpoints (if using custom backend)
  static const String authEndpoint = '/auth';
  static const String productsEndpoint = '/products';
  static const String cartEndpoint = '/cart';
  static const String ordersEndpoint = '/orders';
  
  // HTTP Headers
  static const String contentTypeHeader = 'Content-Type';
  static const String authorizationHeader = 'Authorization';
  static const String applicationJson = 'application/json';
  
  // Query Parameters
  static const String paramCategory = 'category';
  static const String paramSearch = 'search';
  static const String paramLimit = 'limit';
  static const String paramOffset = 'offset';
  static const String paramOrderBy = 'order_by';
  
  // Realtime Channels
  static const String channelProducts = 'products';
  static const String channelCart = 'cart';
  static const String channelOrders = 'orders';
  
  // Storage Buckets (if using Supabase Storage)
  static const String bucketProducts = 'products';
  static const String bucketAvatars = 'avatars';
  
  // Error Codes
  static const String errorCodeUnauthorized = '401';
  static const String errorCodeForbidden = '403';
  static const String errorCodeNotFound = '404';
  static const String errorCodeServerError = '500';
}