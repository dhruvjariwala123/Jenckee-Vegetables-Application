import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/entities/product_entity.dart';
import '../../../domain/usecases/fetch_products_usecase.dart';
part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final FetchProductsUsecase fetchProductsUsecase;

  ProductBloc({
    required this.fetchProductsUsecase,
  }) : super(ProductInitial()) {
    on<FetchProductsEvent>(_onFetchProducts);
  }

  Future<void> _onFetchProducts(
      FetchProductsEvent event, Emitter<ProductState> emit) async {
    emit(ProductLoadingState());
    final result = await fetchProductsUsecase.execute();
    result.fold(
      (l) => emit(FetchProductsFailureState(errorMessage: l.toString())),
      (r) => emit(FetchProductsSuccessState(products: r)),
    );
  }
}
