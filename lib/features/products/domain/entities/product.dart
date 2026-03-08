import 'package:equatable/equatable.dart';

/// Product entity - Domain layer
class Product extends Equatable {
  
  const Product({
    required this.id,
    required this.name,
    required this.price, required this.stockQuantity, required this.createdAt, required this.updatedAt, this.description,
    this.imageUrl,
    this.category,
    this.isActive = true,
    this.createdBy,
  });
  final String id;
  final String name;
  final String? description;
  final double price;
  final int stockQuantity;
  final String? imageUrl;
  final String? category;
  final bool isActive;
  final String? createdBy;
  final DateTime createdAt;
  final DateTime updatedAt;
  
  /// Check if product is in stock
  bool get isInStock => stockQuantity > 0;
  
  /// Check if product is low stock (less than 10 items)
  bool get isLowStock => stockQuantity > 0 && stockQuantity < 10;
  
  /// Get formatted price
  String get formattedPrice => '\$${price.toStringAsFixed(2)}';
  
  /// Copy with method for creating modified copies
  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    int? stockQuantity,
    String? imageUrl,
    String? category,
    bool? isActive,
    String? createdBy,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      isActive: isActive ?? this.isActive,
      createdBy: createdBy ?? this.createdBy,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }
  
  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    stockQuantity,
    imageUrl,
    category,
    isActive,
    createdBy,
    createdAt,
    updatedAt,
  ];
  
  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, stock: $stockQuantity)';
  }
}