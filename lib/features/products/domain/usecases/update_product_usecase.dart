import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';
import 'package:ecommerce_app/features/products/domain/repositories/product_repository.dart';

class UpdateProductUseCase {

  UpdateProductUseCase(this.repository);
  final ProductRepository repository;

  Future<Either<Failure, Product>> call(UpdateProductParams params) async {
    return await repository.updateProduct(
      id: params.id,
      name: params.name,
      description: params.description,
      price: params.price,
      stockQuantity: params.stockQuantity,
      imageUrl: params.imageUrl,
      category: params.category,
      isActive: params.isActive,
    );
  }
}

class UpdateProductParams extends Equatable {

  const UpdateProductParams({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.stockQuantity,
    this.imageUrl,
    this.category,
    this.isActive,
  });
  final String id;
  final String name;
  final String description;
  final double price;
  final int stockQuantity;
  final String? imageUrl;
  final String? category;
  final bool? isActive;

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
      ];
}