import 'package:equatable/equatable.dart';
import '../../data/model/cart_model.dart';
import 'cart_product_entity.dart';

class CartEntity extends Equatable {
  String id;
  String userId;
  List<CartProductEntity> products;

  CartEntity({
    required this.id,
    required this.userId,
    required this.products,
  });

  // Factory method to create CartEntity from CartModel
  factory CartEntity.fromModel(CartModel model) {
    return CartEntity(
      id: model.id,
      userId: model.userId,
      products:
          model.products.map((cartProductModel) => cartProductModel).toList(),
    );
  }

  @override
  List<Object?> get props => [id, userId, products];
}
