import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';
import 'package:ecommerce_app/features/products/domain/repositories/product_repository.dart';

class CreateProductUseCase {

  CreateProductUseCase(this.repository);
  final ProductRepository repository;

  Future<Either<Failure, Product>> call(CreateProductParams params) async {
    return await repository.createProduct(
      name: params.name,
      description: params.description,
      price: params.price,
      stockQuantity: params.stockQuantity,
      imageUrl: params.imageUrl,
      category: params.category,
    );
  }
}

class CreateProductParams extends Equatable {

  const CreateProductParams({
    required this.name,
    required this.description,
    required this.price,
    required this.stockQuantity,
    this.imageUrl,
    this.category,
  });
  final String name;
  final String description;
  final double price;
  final int stockQuantity;
  final String? imageUrl;
  final String? category;

  @override
  List<Object?> get props => [
        name,
        description,
        price,
        stockQuantity,
        imageUrl,
        category,
      ];
}