part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

class ProductInitial extends ProductState {}

class ProductLoadingState extends ProductState {}

class FetchProductsSuccessState extends ProductState {
  final List<ProductEntity> products;

  const FetchProductsSuccessState({required this.products});

  @override
  List<Object> get props => [products];
}

class FetchProductsFailureState extends ProductState {
  final String errorMessage;

  const FetchProductsFailureState({required this.errorMessage});

  @override
  List<Object> get props => [errorMessage];
}
