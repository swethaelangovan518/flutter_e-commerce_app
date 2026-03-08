import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class RemoveFromCartUseCase {

  RemoveFromCartUseCase(this.repository);
  final CartRepository repository;

  Future<Either<Failure, void>> call(RemoveFromCartParams params) async {
    return await repository.removeFromCart(params.cartItemId);
  }
}

class RemoveFromCartParams extends Equatable {

  const RemoveFromCartParams({required this.cartItemId});
  final String cartItemId;

  @override
  List<Object> get props => [cartItemId];
}