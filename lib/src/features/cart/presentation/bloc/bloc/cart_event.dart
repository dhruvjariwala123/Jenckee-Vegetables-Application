part of 'cart_bloc.dart';

sealed class CartEvent extends Equatable {
  const CartEvent();

  @override
  List<Object?> get props => [];
}

class CreateCartEvent extends CartEvent {
  final CartEntity cart;

  const CreateCartEvent({required this.cart});

  @override
  List<Object?> get props => [cart];
}

class FetchCartEvent extends CartEvent {
  final String userId;

  const FetchCartEvent({required this.userId});

  @override
  List<Object?> get props => [userId];
}

class UpdateCartEvent extends CartEvent {
  final CartEntity cart;

  const UpdateCartEvent({required this.cart});

  @override
  List<Object?> get props => [cart];
}

class AddProductToCartEvent extends CartEvent {
  String userId;
  CartProductEntity newProduct;
  AddProductToCartEvent({required this.userId, required this.newProduct});

  @override
  List<Object?> get props => [userId, newProduct];
}

class DeleteProductFromCartEvent extends CartEvent {
  String userId;
  String productId;
  DeleteProductFromCartEvent({required this.userId, required this.productId});

  @override
  List<Object?> get props => [userId, productId];
}

class IncreseSelectedPacketCountEvent extends CartEvent {
  ProductPacketSizeEntity selectedPacket;
  IncreseSelectedPacketCountEvent({required this.selectedPacket});
  @override
  List<Object?> get props => [selectedPacket];
}

class DecreaseSelectedPacketCountEvent extends CartEvent {
  ProductPacketSizeEntity selectedPacket;
  DecreaseSelectedPacketCountEvent({required this.selectedPacket});
  @override
  List<Object?> get props => [selectedPacket];
}
