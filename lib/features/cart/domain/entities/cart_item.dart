import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';

class CartItem extends Equatable {
  const CartItem({
    required this.id,
    required this.productId,
    required this.quantity,
    this.product,
    this.createdAt,
    this.updatedAt,
  });

  final String id;
  final String productId;
  final int quantity;
  final Product? product;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  // Calculate subtotal using product price
  double get subtotal => (product?.price ?? 0.0) * quantity;
  
  // Formatted subtotal for display
  String get formattedSubtotal => '\$${subtotal.toStringAsFixed(2)}';

  CartItem copyWith({
    String? id,
    String? productId,
    int? quantity,
    Product? product,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      product: product ?? this.product,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  List<Object?> get props => [
        id,
        productId,
        quantity,
        product,
        createdAt,
        updatedAt,
      ];
}