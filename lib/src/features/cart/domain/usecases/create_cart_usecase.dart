import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class CreateCartUsecase {
  final CartRepository repository;

  CreateCartUsecase(this.repository);

  Future<void> call(CartEntity cart) async {
    return await repository.createCart(cart);
  }
}
