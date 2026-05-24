import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class UpdateCartUsecase {
  final CartRepository repository;

  UpdateCartUsecase(this.repository);

  Future<void> call(CartEntity cart) async {
    return await repository.updateCart(cart);
  }
}
