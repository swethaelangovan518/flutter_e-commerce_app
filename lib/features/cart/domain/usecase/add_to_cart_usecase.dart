import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:ecommerce_app/core/error/failures.dart';
import 'package:ecommerce_app/features/cart/domain/entities/cart_item.dart';
import 'package:ecommerce_app/features/cart/domain/repositories/cart_repository.dart';

class AddToCartUseCase {

  AddToCartUseCase(this.repository);
  final CartRepository repository;

  Future<Either<Failure, CartItem>> call(AddToCartParams params) async {
    return await repository.addToCart(
      productId: params.productId,
      quantity: params.quantity,
    );
  }
}

class AddToCartParams extends Equatable {

  const AddToCartParams({
    required this.productId,
    this.quantity = 1,
  });
  final String productId;
  final int quantity;

  @override
  List<Object> get props => [productId, quantity];
}