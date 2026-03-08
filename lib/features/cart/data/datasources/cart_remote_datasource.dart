import 'package:ecommerce_app/features/cart/data/models/cart_item_model.dart';
import 'package:ecommerce_app/core/error/exceptions.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

abstract class CartRemoteDataSource {
  Future<List<CartItemModel>> getCartItems();
  Stream<List<CartItemModel>> watchCartItems();
  Future<CartItemModel> addToCart({
    required String productId,
    required int quantity,
  });
  Future<CartItemModel> updateCartItem({
    required String id,
    required int quantity,
  });
  Future<void> removeFromCart(String itemId);
  Future<void> clearCart();
}

class CartRemoteDataSourceImpl implements CartRemoteDataSource {

  CartRemoteDataSourceImpl({required this.supabaseClient});
  final SupabaseClient supabaseClient;

  @override
  Future<List<CartItemModel>> getCartItems() async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw ServerException();

      final response = await supabaseClient
          .from('cart_items')
          .select('*, products(*)')
          .eq('user_id', userId);

      return (response as List)
          .map((item) => CartItemModel.fromJson(item))
          .toList();
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Stream<List<CartItemModel>> watchCartItems() {
    final userId = supabaseClient.auth.currentUser?.id;
    if (userId == null) return Stream.value([]);

    return supabaseClient
        .from('cart_items')
        .stream(primaryKey: ['id'])
        .eq('user_id', userId)
        .map((data) => data.map((item) => CartItemModel.fromJson(item)).toList());
  }

  @override
  Future<CartItemModel> addToCart({
    required String productId,
    required int quantity,
  }) async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw ServerException();

      final response = await supabaseClient
          .from('cart_items')
          .insert({
            'user_id': userId,
            'product_id': productId,
            'quantity': quantity,
          })
          .select('*, products(*)')
          .single();

      return CartItemModel.fromJson(response);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<CartItemModel> updateCartItem({
    required String id,
    required int quantity,
  }) async {
    try {
      final response = await supabaseClient
          .from('cart_items')
          .update({'quantity': quantity})
          .eq('id', id)
          .select('*, products(*)')
          .single();

      return CartItemModel.fromJson(response);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> removeFromCart(String itemId) async {
    try {
      await supabaseClient
          .from('cart_items')
          .delete()
          .eq('id', itemId);
    } catch (e) {
      throw ServerException();
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      final userId = supabaseClient.auth.currentUser?.id;
      if (userId == null) throw ServerException();

      await supabaseClient
          .from('cart_items')
          .delete()
          .eq('user_id', userId);
    } catch (e) {
      throw ServerException();
    }
  }
}