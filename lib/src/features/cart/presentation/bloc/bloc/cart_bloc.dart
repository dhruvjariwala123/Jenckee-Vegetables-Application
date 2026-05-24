import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:jenckee_vegetables_first_app/src/core/exceptions/app_exceptions.dart';
import 'package:jenckee_vegetables_first_app/src/core/shared/entities/product_packet_size_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/add_product_to_cart_usecase.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/usecases/delete_product_from_cart.dart';
import '../../../domain/entities/cart_entity.dart';
import '../../../domain/usecases/create_cart_usecase.dart';
import '../../../domain/usecases/fetch_cart_usecase.dart';
import '../../../domain/usecases/update_cart_usecase.dart';

part 'cart_event.dart';
part 'cart_state.dart';

class CartBloc extends Bloc<CartEvent, CartState> {
  final CreateCartUsecase createCartUsecase;
  final FetchCartUsecase fetchCartUsecase;
  final UpdateCartUsecase updateCartUsecase;
  final AddProductToCartUsecase addProductToCartUsecase;
  final DeleteProductFromCartUsecase deleteProductFromCartUsecase;

  CartBloc({
    required this.createCartUsecase,
    required this.fetchCartUsecase,
    required this.updateCartUsecase,
    required this.addProductToCartUsecase,
    required this.deleteProductFromCartUsecase,
  }) : super(CartInitial()) {
    on<CreateCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        await createCartUsecase(event.cart);
        emit(CreateCartSuccessState());
      } catch (error) {
        emit(CartFailureState(errorMessage: error.toString()));
      }
    });

    on<FetchCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        final cart = await fetchCartUsecase(event.userId);
        emit(FetchCartSuccessState(cart: cart));
      } catch (error) {
        emit(CartFailureState(errorMessage: error.toString()));
      }
    });

    on<UpdateCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        await updateCartUsecase(event.cart);
        emit(UpdateCartSuccessState());
      } catch (error) {
        emit(CartFailureState(errorMessage: error.toString()));
      }
    });

    on<AddProductToCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        await addProductToCartUsecase(event.userId, event.newProduct);
        emit(AddProductToCartSuccessState());
      } catch (error) {
        print(error is ProductAlreadyExistInCartException);
        if (error is ProductAlreadyExistInCartException) {
          emit(const ProductAlreadyExistInCartState());
        } else {
          emit(CartFailureState(errorMessage: error.toString()));
        }
      }
    });

    on<DeleteProductFromCartEvent>((event, emit) async {
      emit(CartLoadingState());
      try {
        await deleteProductFromCartUsecase(event.userId, event.productId);
        emit(DeleteProductFromCartSuccessState());
      } catch (error) {
        emit(CartFailureState(errorMessage: error.toString()));
      }
    });

    on<IncreseSelectedPacketCountEvent>((event, emit) async {
      if (event.selectedPacket.selectedCount <
          event.selectedPacket.maxOrderCount) {
        event.selectedPacket.selectedCount++;
        emit(SelectedPacketChangeState(selectedPacket: event.selectedPacket));
      }
    });

    on<DecreaseSelectedPacketCountEvent>((event, emit) async {
      if (event.selectedPacket.selectedCount > 0) {
        event.selectedPacket.selectedCount--;
        emit(SelectedPacketChangeState(selectedPacket: event.selectedPacket));
      }
    });
  }
}
