import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';

abstract class ProductRepository {
  Future<Either<Failure, List<Product>>> getProducts({
    String? category,
    String? searchQuery,
  });

  Future<Either<Failure, Product>> getProduct(String id);

  Future<Either<Failure, Product>> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
  });

  Future<Either<Failure, Product>> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? imageUrl,
    String? category,
    bool? isActive,
  });

  Future<Either<Failure, void>> deleteProduct(String id);

  Stream<List<Product>> watchProducts();
}