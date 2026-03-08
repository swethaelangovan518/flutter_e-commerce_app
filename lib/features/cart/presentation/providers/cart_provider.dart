import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:ecommerce_app/config/providers/app_providers.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

/// =======================
/// CART STATE
/// =======================
class CartState {
  const CartState({
    this.items = const [],
    this.isLoading = false,
    this.error,
  });

  final List<CartItem> items;
  final bool isLoading;
  final String? error;

  double get totalAmount {
    return items.fold(0.0, (sum, item) => sum + item.subtotal);
  }

  int get totalItems {
    return items.fold(0, (sum, item) => sum + item.quantity);
  }

  String get formattedTotal => '\$${totalAmount.toStringAsFixed(2)}';

  CartState copyWith({
    List<CartItem>? items,
    bool? isLoading,
    String? error,
  }) {
    return CartState(
      items: items ?? this.items,
      isLoading: isLoading ?? this.isLoading,
      error: error,
    );
  }
}

/// =======================
/// CART NOTIFIER
/// =======================
class CartNotifier extends StateNotifier<CartState> {
  CartNotifier(this.cartRepository) : super(const CartState());

  final CartRepository cartRepository;
  bool _isCurrentlyLoading = false;

  /// Load cart items
  Future<void> loadCartItems() async {
    // If already loading, wait for it to complete
    if (_isCurrentlyLoading) {
      await Future.delayed(const Duration(milliseconds: 100));
      if (_isCurrentlyLoading) {
        return;
      }
    }

    _isCurrentlyLoading = true;
    state = state.copyWith(isLoading: true, error: null);

    try {
      final result = await cartRepository
          .getCartItems()
          .timeout(
            const Duration(seconds: 10),
            onTimeout: () => throw Exception('Request timed out'),
          );

      result.fold(
        (failure) {
          state = state.copyWith(
            isLoading: false,
            error: failure.message,
          );
        },
        (items) {
          state = state.copyWith(
            items: items,
            isLoading: false,
            error: null,
          );
        },
      );
    } catch (e) {
      state = state.copyWith(
        isLoading: false,
        error: 'Failed to load cart: $e',
      );
    } finally {
      _isCurrentlyLoading = false;
    }
  }

  /// Add item to cart
  Future<bool> addToCart(
    String productId, {
    int quantity = 1,
  }) async {
    try {
      final result = await cartRepository
          .addToCart(
            productId: productId,
            quantity: quantity,
          )
          .timeout(const Duration(seconds: 10));

      return await result.fold(
        (failure) {
          state = state.copyWith(error: failure.message);
          return false;
        },
        (_) async {
          // Wait for database to update, then reload
          await Future.delayed(const Duration(milliseconds: 300));
          await loadCartItems();
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(error: 'Failed to add to cart: $e');
      return false;
    }
  }

  /// Update quantity
  Future<bool> updateQuantity(String id, int quantity) async {
    if (quantity <= 0) {
      return removeItem(id);
    }

    try {
      final result = await cartRepository
          .updateCartItem(
            id: id,
            quantity: quantity,
          )
          .timeout(const Duration(seconds: 10));

      return result.fold(
        (failure) {
          state = state.copyWith(error: failure.message);
          return false;
        },
        (item) {
          final updatedItems = state.items.map((cartItem) {
            return cartItem.id == id ? item : cartItem;
          }).toList();

          state = state.copyWith(items: updatedItems, error: null);
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(error: 'Failed to update quantity: $e');
      return false;
    }
  }

  /// Remove single item
  Future<bool> removeItem(String id) async {
    try {
      final result = await cartRepository
          .removeFromCart(id)
          .timeout(const Duration(seconds: 10));

      return result.fold(
        (failure) {
          state = state.copyWith(error: failure.message);
          return false;
        },
        (_) {
          final updatedItems =
              state.items.where((item) => item.id != id).toList();

          state = state.copyWith(items: updatedItems, error: null);
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(error: 'Failed to remove item: $e');
      return false;
    }
  }

  /// Clear entire cart
  Future<bool> clearCart() async {
    try {
      final result = await cartRepository
          .clearCart()
          .timeout(const Duration(seconds: 10));

      return result.fold(
        (failure) {
          state = state.copyWith(error: failure.message);
          return false;
        },
        (_) {
          state = const CartState();
          return true;
        },
      );
    } catch (e) {
      state = state.copyWith(error: 'Failed to clear cart: $e');
      return false;
    }
  }

  void clearError() {
    state = state.copyWith(error: null);
  }
}

/// =======================
/// PROVIDERS
/// =======================

final cartProvider = StateNotifierProvider<CartNotifier, CartState>((ref) {
  final cartRepository = ref.watch(cartRepositoryProvider);
  return CartNotifier(cartRepository);
});

final cartItemsProvider = Provider<List<CartItem>>((ref) {
  return ref.watch(cartProvider).items;
});

final cartTotalProvider = Provider<double>((ref) {
  return ref.watch(cartProvider).totalAmount;
});

final cartItemsCountProvider = Provider<int>((ref) {
  return ref.watch(cartProvider).totalItems;
});

final cartLoadingProvider = Provider<bool>((ref) {
  return ref.watch(cartProvider).isLoading;
});