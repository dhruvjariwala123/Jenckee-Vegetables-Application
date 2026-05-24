import '../repositories/cart_repository.dart';

class DeleteProductFromCartUsecase {
  final CartRepository repository;

  DeleteProductFromCartUsecase(this.repository);

  Future<void> call(
    String userId,
    String productId,
  ) async {
    return await repository.deleteProductFromCart(userId, productId);
  }
}
