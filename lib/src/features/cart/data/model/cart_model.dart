import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';

import '../../domain/entities/cart_entity.dart';
import 'cart_product_model.dart';

class CartModel extends CartEntity {
  CartModel({
    required super.id,
    required super.userId,
    required List<CartProductModel> products,
  }) : super(
          products: products
              .map((product) => CartProductEntity.fromCartProductModel(product))
              .toList(),
        );

  factory CartModel.fromJson(Map<String, dynamic> json) {
    return CartModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      products: (json['products'] as List)
          .map((productJson) => CartProductModel.fromJson(productJson))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'products': products.map((product) => product.toJson()).toList(),
    };
  }
}
