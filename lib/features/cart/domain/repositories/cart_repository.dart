import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';

abstract class CartRepository {
  /// Get all cart items for current user
  Future<Either<Failure, List<CartItem>>> getCartItems();

  /// Add product to cart
  Future<Either<Failure, CartItem>> addToCart({
    required String productId,
    int quantity = 1,
  });

  /// Update cart item quantity
  Future<Either<Failure, CartItem>> updateCartItem({
    required String id,
    required int quantity,
  });

  /// Remove item from cart
  Future<Either<Failure, void>> removeFromCart(String id);

  /// Clear all cart items
  Future<Either<Failure, void>> clearCart();
}