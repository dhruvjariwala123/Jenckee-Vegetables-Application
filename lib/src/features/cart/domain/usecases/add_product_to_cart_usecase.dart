import '../entities/cart_product_entity.dart';
import '../repositories/cart_repository.dart';

class AddProductToCartUsecase {
  final CartRepository repository;

  AddProductToCartUsecase(this.repository);

  Future<void> call(
    String userId,
    CartProductEntity newProduct,
  ) async {
    return repository.addProductToCart(userId, newProduct);
  }
}
