import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';

class CartItemModel extends CartItem {
  const CartItemModel({
    required super.id,
    required super.productId,
    required super.quantity,
    super.product,
    super.createdAt,
    super.updatedAt,
  });

  // From Supabase cart_with_products view
  factory CartItemModel.fromJson(Map<String, dynamic> json) {
    // Create a Product entity from the joined data in the view
    final product = Product(
      id: json['product_id'] as String? ?? '',
      name: json['product_name'] as String? ?? 'Unknown Product',
      description: json['product_description'] as String?,
      price: (json['product_price'] is int)
          ? (json['product_price'] as int).toDouble()
          : (json['product_price'] as double? ?? 0.0),
      stockQuantity: json['product_stock'] as int? ?? 0,
      imageUrl: json['product_image_url'] as String?,
      category: json['product_category'] as String?,
      isActive: json['product_is_active'] as bool? ?? true,
      createdBy: json['product_created_by'] as String?,
      createdAt: DateTime.now(), // Use current time as fallback
      updatedAt: DateTime.now(), // Use current time as fallback
    );

    return CartItemModel(
      id: json['id'] as String? ?? '',
      productId: json['product_id'] as String? ?? '',
      quantity: json['quantity'] as int? ?? 1,
      product: product,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'] as String)
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'] as String)
          : null,
    );
  }

  // To JSON for Supabase insert/update
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'product_id': productId,
      'quantity': quantity,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }

  @override
  CartItemModel copyWith({
    String? id,
    String? productId,
    int? quantity,
    Product? product,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return CartItemModel(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      quantity: quantity ?? this.quantity,
      product: product ?? this.product,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
}