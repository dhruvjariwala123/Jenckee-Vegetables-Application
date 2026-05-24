part of 'cart_bloc.dart';

sealed class CartState extends Equatable {
  const CartState();

  @override
  List<Object?> get props => [];
}

class CartInitial extends CartState {}

class CartLoadingState extends CartState {}

class CreateCartSuccessState extends CartState {}

class FetchCartSuccessState extends CartState {
  final CartEntity cart;

  const FetchCartSuccessState({required this.cart});

  @override
  List<Object?> get props => [cart];
}

class UpdateCartSuccessState extends CartState {}

class AddProductToCartSuccessState extends CartState {}

class DeleteProductFromCartSuccessState extends CartState {}

class CartFailureState extends CartState {
  final String errorMessage;

  const CartFailureState({required this.errorMessage});

  @override
  List<Object?> get props => [errorMessage];
}

class SelectedPacketChangeState extends CartState {
  final ProductPacketSizeEntity selectedPacket;

  const SelectedPacketChangeState({required this.selectedPacket});

  @override
  List<Object?> get props => [selectedPacket];
}

class ProductAlreadyExistInCartState extends CartState {
  const ProductAlreadyExistInCartState();

  @override
  List<Object?> get props => [];
}
