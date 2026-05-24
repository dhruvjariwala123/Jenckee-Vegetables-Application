import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/usecases/fetch_order_schedule_useCase.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/usecases/place_order_usecase.dart';

import '../../domain/entities/order_schedule_entity.dart';

part 'order_event.dart';
part 'order_state.dart';

class OrderBloc extends Bloc<OrderEvent, OrderState> {
  final FetchOrderScheduleUseCase fetchOrderScheduleUseCase;
  final PlaceOrderUsecase placeOrderUsecase;
  OrderBloc({
    required this.fetchOrderScheduleUseCase,
    required this.placeOrderUsecase,
  }) : super(OrderInitial()) {
    on<FetchOrderScheduleEvent>((event, emit) async {
      emit(const OrderScheduleLoadingState());
      try {
        final schedule = await fetchOrderScheduleUseCase(event.date);
        if (schedule != null) {
          emit(OrderScheduleLoadedState(schedule));
        } else {
          emit(const OrderScheduleErrorState(
              'No schedule found for the selected date.'));
        }
      } catch (e) {
        emit(OrderScheduleErrorState(
            'Failed to load schedule: ${e.toString()}'));
      }
    });

    on<PlaceOrderEvent>(
      (event, emit) async {
        emit(OrderLoadingState());
        try {
          await placeOrderUsecase.call(event.orderEntity, event.cartId);
          emit(PlaceOrderSuccessState());
        } catch (e) {
          emit(OrderScheduleErrorState(
              'Failed to load schedule: ${e.toString()}'));
        }
      },
    );
  }
}
