import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ecommerce_app/core/error/exceptions.dart';
import 'package:ecommerce_app/features/products/data/models/product_model.dart';

abstract class ProductRemoteDataSource {
  Future<List<ProductModel>> getProducts({String? category, String? searchQuery});
  Future<ProductModel> getProduct(String id);
  Future<ProductModel> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
  });
  Future<ProductModel> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
    bool? isActive,
  });
  Future<void> deleteProduct(String id);
  Stream<List<ProductModel>> watchProducts();

  Future<dynamic> searchProducts(String query) async {}

  Future<dynamic> getProductById(String id) async {}
}

class ProductRemoteDataSourceImpl implements ProductRemoteDataSource {

  ProductRemoteDataSourceImpl({required this.supabaseClient});
  final SupabaseClient supabaseClient;

  @override
  Future<List<ProductModel>> getProducts({
    String? category,
    String? searchQuery,
  }) async {
    try {
      var query = supabaseClient.from('products').select();
      query = query.eq('is_active', true);

      if (category != null && category.isNotEmpty) {
        query = query.eq('category', category);
      }

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query = query.ilike('name', '%$searchQuery%');
      }

      final response = await query.order('created_at', ascending: false);
      
      return (response as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();
    } catch (e) {
      throw ServerException('Failed to fetch products: $e');
    }
  }

  @override
  Future<ProductModel> getProduct(String id) async {
    try {
      final response = await supabaseClient
          .from('products')
          .select()
          .eq('id', id)
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException('Failed to fetch product: $e');
    }
  }

  @override
  Future<ProductModel> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
  }) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;

      final response = await supabaseClient.from('products').insert({
        'name': name,
        'description': description,
        'price': price,
        'stock_quantity': stockQuantity,
        'image_url': imageUrl,
        'category': category,
        'created_by': userId,
      }).select().single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException('Failed to create product: $e');
    }
  }

  @override
  Future<ProductModel> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
    bool? isActive,
  }) async {
    try {
      final response = await supabaseClient
          .from('products')
          .update({
            'name': name,
            'description': description,
            'price': price,
            'stock_quantity': stockQuantity,
            'image_url': imageUrl,
            'category': category,
            if (isActive != null) 'is_active': isActive,
          })
          .eq('id', id)
          .select()
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      throw ServerException('Failed to update product: $e');
    }
  }

  @override
  Future<void> deleteProduct(String id) async {
    try {
      await supabaseClient.from('products').delete().eq('id', id);
    } catch (e) {
      throw ServerException('Failed to delete product: $e');
    }
  }

  @override
  Stream<List<ProductModel>> watchProducts() {
    return supabaseClient
        .from('products')
        .stream(primaryKey: ['id'])
        .eq('is_active', true)
        .order('created_at', ascending: false)
        .map((data) {
          return data.map((json) => ProductModel.fromJson(json)).toList();
        });
  }
  
  @override
  Future<dynamic> searchProducts(String query) {
  
    throw UnimplementedError();
  }
  
  @override
  Future<dynamic> getProductById(String id) {
     
    throw UnimplementedError();
  }
}