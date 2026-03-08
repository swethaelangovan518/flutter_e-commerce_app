import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

import 'package:ecommerce_app/features/products/data/models/product_model.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';

// Product state
class ProductState {
  const ProductState({
    this.products = const [],
    this.isLoading = false,
    this.error,
    this.hasMore = true,
  });

  final List<Product> products;
  final bool isLoading;
  final String? error;
  final bool hasMore;

  ProductState copyWith({
    List<Product>? products,
    bool? isLoading,
    String? error,
    bool? hasMore,
  }) {
    return ProductState(
      products: products ?? this.products,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}

// Product notifier
class ProductNotifier extends StateNotifier<ProductState> {
  ProductNotifier(this._supabase) : super(const ProductState()) {
    _subscribeToRealtimeUpdates();
    loadProducts();
  }

  final SupabaseClient _supabase;
  RealtimeChannel? _realtimeChannel;

  // Subscribe to realtime product updates
  void _subscribeToRealtimeUpdates() {
    _realtimeChannel = _supabase
        .channel('products')
        .onPostgresChanges(
          event: PostgresChangeEvent.all,
          schema: 'public',
          table: 'products',
          callback: (payload) {
            loadProducts(refresh: true);
          },
        )
        .subscribe();
  }

  // Load products from Supabase
  Future<void> loadProducts({
    bool refresh = false,
    String? category,
    String? searchQuery,
  }) async {
    if (refresh) {
      state = const ProductState(isLoading: true);
    } else {
      state = state.copyWith(isLoading: true, error: null);
    }

    try {
      final query = _supabase.from('products').select();

      query.eq('is_active', true);
      query.order('created_at', ascending: false);

      if (category != null && category.isNotEmpty) {
        query.eq('category', category);
      }

      if (searchQuery != null && searchQuery.isNotEmpty) {
        query.ilike('name', '%$searchQuery%');
      }

      final response = await query;

      final products = (response as List)
          .map((json) => ProductModel.fromJson(json))
          .toList();

      state = state.copyWith(
        products: products,
        isLoading: false,
        error: null,
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load products: $e',
      );
    }
  }

  // Get single product
  Future<Product?> getProduct(String id) async {
    try {
      final response = await _supabase
          .from('products')
          .select()
          .eq('id', id)
          .single();

      return ProductModel.fromJson(response);
    } catch (e) {
      state = state.copyWith(error: 'Failed to fetch product: $e');
      return null;
    }
  }

  // Create product (Admin only)
  Future<bool> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final userId = _supabase.auth.currentUser?.id;

      final response = await _supabase.from('products').insert({
        'name': name,
        'description': description,
        'price': price,
        'stock_quantity': stockQuantity,
        'image_url': imageUrl,
        'category': category,
        'created_by': userId,
      }).select().single();

      final newProduct = ProductModel.fromJson(response);

      state = state.copyWith(
        products: [newProduct, ...state.products],
        isLoading: false,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to create product: $e',
      );
      return false;
    }
  }

  // Update product (Admin only)
  Future<bool> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
    bool? isActive,
  }) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      final response = await _supabase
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

      final updatedProduct = ProductModel.fromJson(response);

      final updatedProducts = state.products.map((p) {
        return p.id == id ? updatedProduct : p;
      }).toList();

      state = state.copyWith(
        products: updatedProducts,
        isLoading: false,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to update product: $e',
      );
      return false;
    }
  }

  // Delete product (Admin only)
  Future<bool> deleteProduct(String id) async {
    state = state.copyWith(isLoading: true, error: null);

    try {
      await _supabase.from('products').delete().eq('id', id);

      final updatedProducts = state.products.where((p) => p.id != id).toList();

      state = state.copyWith(
        products: updatedProducts,
        isLoading: false,
      );

      return true;
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to delete product: $e',
      );
      return false;
    }
  }

  // Clear error
  void clearError() {
    state = state.copyWith(error: null);
  }

  @override
  void dispose() {
    _realtimeChannel?.unsubscribe();
    super.dispose();
  }
}

// Providers
final productProvider =
    StateNotifierProvider<ProductNotifier, ProductState>((ref) {
  final supabase = Supabase.instance.client;
  return ProductNotifier(supabase);
});

// Get products list
final productsListProvider = Provider<List<Product>>((ref) {
  return ref.watch(productProvider).products;
});

// Get loading state
final productsLoadingProvider = Provider<bool>((ref) {
  return ref.watch(productProvider).isLoading;
});

// Get categories
final categoriesProvider = Provider<List<String>>((ref) {
  final products = ref.watch(productsListProvider);
  final categories = products
      .where((p) => p.category != null)
      .map((p) => p.category!)
      .toSet()
      .toList();
  categories.sort();
  return categories;
});