import 'package:dartz/dartz.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class GetCartItemsUseCase {

  GetCartItemsUseCase(this.repository);
  final CartRepository repository;

  Future<Either<Failure, List<CartItem>>> call() async {
    return await repository.getCartItems();
  }
}