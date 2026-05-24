import 'package:jenckee_vegetables_first_app/src/core/exceptions/app_exceptions.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';

import '../../domain/entities/cart_entity.dart';
import '../../domain/repositories/cart_repository.dart';
import '../data_source/cart_remote_data_source.dart';
import '../model/cart_model.dart';
import '../model/cart_product_model.dart';

class CartRepositoryImpl implements CartRepository {
  final CartRemoteDataSource remoteDataSource;

  CartRepositoryImpl(this.remoteDataSource);

  @override
  Future<void> createCart(CartEntity cart) async {
    final cartModel = CartModel(
      id: cart.id,
      userId: cart.userId,
      products:
          cart.products.map((e) => CartProductModel.fromEntity(e)).toList(),
    );
    return await remoteDataSource.createCart(cartModel);
  }

  @override
  Future<void> updateCart(CartEntity cart) async {
    final cartModel = CartModel(
      id: cart.id,
      userId: cart.userId,
      products:
          cart.products.map((e) => CartProductModel.fromEntity(e)).toList(),
    );
    return await remoteDataSource.updateCart(cartModel);
  }

  @override
  Future<CartEntity> fetchCart(String userId) async {
    final cartModel = await remoteDataSource.fetchCart(userId);
    return CartEntity.fromModel(cartModel);
  }

  @override
  Future<void> addProductToCart(
    String userId,
    CartProductEntity newProduct,
  ) async {
    final cart = await fetchCart(userId);
    final existingProductIndex =
        cart.products.indexWhere((product) => product.id == newProduct.id);
    print("index: $existingProductIndex");
    if (existingProductIndex == -1) {
      cart.products.add(newProduct);
      final cartModel = CartModel(
        id: cart.id,
        userId: cart.userId,
        products:
            cart.products.map((e) => CartProductModel.fromEntity(e)).toList(),
      );
      return remoteDataSource.updateCart(cartModel);
    } else {
      throw (ProductAlreadyExistInCartException(
          "Product already exist in cart"));
    }
  }

  @override
  Future<void> deleteProductFromCart(String userId, String productId) async {
    final cart = await fetchCart(userId);
    cart.products =
        cart.products.where((product) => product.id != productId).toList();
    return updateCart(cart);
  }
}
