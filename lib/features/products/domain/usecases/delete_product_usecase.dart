import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/products/domain/repositories/product_repository.dart';

class DeleteProductUseCase {

  DeleteProductUseCase(this.repository);
  final ProductRepository repository;

  Future<Either<Failure, void>> call(DeleteProductParams params) async {
    return await repository.deleteProduct(params.productId);
  }
}

class DeleteProductParams extends Equatable {

  const DeleteProductParams({required this.productId});
  final String productId;

  @override
  List<Object> get props => [productId];
}