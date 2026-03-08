import 'package:ecommerce_app/core/error/exceptions.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';

abstract class ProductLocalDataSource {
  Future<List<ProductModel>> getCachedProducts();
  Future<void> cacheProducts(List<ProductModel> products);
  Future<ProductModel?> getCachedProductById(String id);
  Future<void> clearCache();
}

/// Web-compatible implementation using in-memory cache
/// For mobile, you can create a separate implementation using sqflite
class ProductLocalDataSourceImpl implements ProductLocalDataSource {
  
  ProductLocalDataSourceImpl();
  // In-memory cache for web
  final Map<String, ProductModel> _cache = {};

  @override
  Future<List<ProductModel>> getCachedProducts() async {
    try {
      return _cache.values.toList();
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> cacheProducts(List<ProductModel> products) async {
    try {
      _cache.clear();
      for (var product in products) {
        _cache[product.id] = product;
      }
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<ProductModel?> getCachedProductById(String id) async {
    try {
      return _cache[id];
    } catch (e) {
      throw CacheException();
    }
  }

  @override
  Future<void> clearCache() async {
    try {
      _cache.clear();
    } catch (e) {
      throw CacheException();
    }
  }
}