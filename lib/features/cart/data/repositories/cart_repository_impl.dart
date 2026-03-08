import 'package:dartz/dartz.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/cart/data/models/cart_item_model.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  CartRepositoryImpl({required this.supabaseClient});

  final SupabaseClient supabaseClient;

  String? get _userId => supabaseClient.auth.currentUser?.id;

  @override
  Future<Either<Failure, List<CartItem>>> getCartItems() async {
    try {
      if (_userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }

      // Query the cart_with_products view for complete data
      final response = await supabaseClient
          .from('cart_with_products')
          .select()
          .eq('user_id', _userId!);

      final cartItems = (response as List)
          .map((json) => CartItemModel.fromJson(json))
          .toList();

      return Right(cartItems);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to load cart: $e'));
    }
  }

  @override
  Future<Either<Failure, CartItem>> addToCart({
    required String productId,
    int quantity = 1,
  }) async {
    try {
      if (_userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }

      // Check if item already exists in cart
      final existingItems = await supabaseClient
          .from('cart_items')
          .select()
          .eq('user_id', _userId!)
          .eq('product_id', productId);

      if (existingItems.isNotEmpty) {
        // Update existing item
        final existingItem = existingItems.first;
        final newQuantity = (existingItem['quantity'] as int) + quantity;

        final updated = await supabaseClient
            .from('cart_items')
            .update({'quantity': newQuantity})
            .eq('id', existingItem['id'])
            .select()
            .single();

        // Fetch complete item data from view
        final completeItem = await supabaseClient
            .from('cart_with_products')
            .select()
            .eq('id', updated['id'])
            .single();

        return Right(CartItemModel.fromJson(completeItem));
      } else {
        // Insert new item
        final inserted = await supabaseClient
            .from('cart_items')
            .insert({
              'user_id': _userId,
              'product_id': productId,
              'quantity': quantity,
            })
            .select()
            .single();

        // Fetch complete item data from view
        final completeItem = await supabaseClient
            .from('cart_with_products')
            .select()
            .eq('id', inserted['id'])
            .single();

        return Right(CartItemModel.fromJson(completeItem));
      }
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to add to cart: $e'));
    }
  }

  @override
  Future<Either<Failure, CartItem>> updateCartItem({
    required String id,
    required int quantity,
  }) async {
    try {
      if (_userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }

      final updated = await supabaseClient
          .from('cart_items')
          .update({'quantity': quantity})
          .eq('id', id)
          .eq('user_id', _userId!)
          .select()
          .single();

      // Fetch complete item data from view
      final completeItem = await supabaseClient
          .from('cart_with_products')
          .select()
          .eq('id', updated['id'])
          .single();

      return Right(CartItemModel.fromJson(completeItem));
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to update cart item: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> removeFromCart(String id) async {
    try {
      if (_userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }

      await supabaseClient
          .from('cart_items')
          .delete()
          .eq('id', id)
          .eq('user_id', _userId!);

      return const Right(null);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to remove from cart: $e'));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      if (_userId == null) {
        return const Left(AuthFailure('User not authenticated'));
      }

      await supabaseClient
          .from('cart_items')
          .delete()
          .eq('user_id', _userId!);

      return const Right(null);
    } on PostgrestException catch (e) {
      return Left(ServerFailure(e.message));
    } catch (e) {
      return Left(ServerFailure('Failed to clear cart: $e'));
    }
  }
}