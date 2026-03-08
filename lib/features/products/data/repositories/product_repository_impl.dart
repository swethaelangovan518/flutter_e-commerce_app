import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/exceptions.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/core/network/network_info.dart';
import 'package:ecommerce_app/features/products/data/datasources/product_remote_datasource.dart';
import 'package:ecommerce_app/features/products/domain/entities/product.dart';
import 'package:ecommerce_app/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {

  ProductRepositoryImpl({
    required this.remoteDataSource,
    required this.networkInfo,
  });
  final ProductRemoteDataSource remoteDataSource;
  final NetworkInfo networkInfo;

  @override
  Future<Either<Failure, List<Product>>> getProducts({
    String? category,
    String? searchQuery,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteProducts = await remoteDataSource.getProducts(
          category: category,
          searchQuery: searchQuery,
        );
        return Right(remoteProducts);
      } on ServerException {
        return const Left(ServerFailure());
      } catch (_) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Stream<List<Product>> watchProducts() {
    try {
      return remoteDataSource.watchProducts();
    } catch (_) {
      return Stream.value([]);
    }
  }

  @override
  Future<Either<Failure, Product>> getProduct(String id) async {
    if (await networkInfo.isConnected) {
      try {
        final remoteProduct = await remoteDataSource.getProductById(id);
        return Right(remoteProduct);
      } on ServerException {
        return const Left(ServerFailure());
      } catch (_) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Product>> createProduct({
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? category,
    String? imageUrl,
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final createdProduct = await remoteDataSource.createProduct(
          name: name,
          description: description,
          price: price,
          stockQuantity: stockQuantity,
          category: category,
          imageUrl: imageUrl,
        );
        return Right(createdProduct);
      } on ServerException {
        return const Left(ServerFailure());
      } catch (_) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, Product>> updateProduct({
    required String id,
    required String name,
    required String description,
    required double price,
    required int stockQuantity,
    String? category,
    String? imageUrl,
    bool? isActive, // ✅ Added to match interface
  }) async {
    if (await networkInfo.isConnected) {
      try {
        final updatedProduct = await remoteDataSource.updateProduct(
          id: id,
          name: name,
          description: description,
          price: price,
          stockQuantity: stockQuantity,
          category: category,
          imageUrl: imageUrl,
          isActive: isActive,
        );
        return Right(updatedProduct);
      } on ServerException {
        return const Left(ServerFailure());
      } catch (_) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }

  @override
  Future<Either<Failure, void>> deleteProduct(String id) async {
    if (await networkInfo.isConnected) {
      try {
        await remoteDataSource.deleteProduct(id);
        return const Right(null);
      } on ServerException {
        return const Left(ServerFailure());
      } catch (_) {
        return const Left(ServerFailure());
      }
    } else {
      return const Left(NetworkFailure());
    }
  }
}