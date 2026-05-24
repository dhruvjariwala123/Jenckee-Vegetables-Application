import '../entities/cart_entity.dart';
import '../repositories/cart_repository.dart';

class FetchCartUsecase {
  final CartRepository repository;

  FetchCartUsecase(this.repository);

  Future<CartEntity> call(String userId) async {
    return await repository.fetchCart(userId);
  }
}
