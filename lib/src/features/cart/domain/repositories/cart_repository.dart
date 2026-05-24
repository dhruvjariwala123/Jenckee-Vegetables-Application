import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';

import '../entities/cart_entity.dart';

abstract class CartRepository {
  Future<void> createCart(CartEntity cart);
  Future<void> updateCart(CartEntity cart);
  Future<CartEntity> fetchCart(String userId);
  Future<void> addProductToCart(String userId, CartProductEntity newProduct);
  Future<void> deleteProductFromCart(String userId, String productId);
}
