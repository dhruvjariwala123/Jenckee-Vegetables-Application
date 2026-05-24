part of 'order_bloc.dart';

sealed class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object> get props => [];
}

final class OrderInitial extends OrderState {}

class OrderLoadingState extends OrderState {}

class OrderScheduleLoadingState extends OrderState {
  const OrderScheduleLoadingState();

  @override
  List<Object> get props => [];
}

class OrderScheduleLoadedState extends OrderState {
  final OrderScheduleEntity schedule;

  const OrderScheduleLoadedState(this.schedule);

  @override
  List<Object> get props => [schedule];
}

class OrderScheduleErrorState extends OrderState {
  final String message;

  const OrderScheduleErrorState(this.message);

  @override
  List<Object> get props => [message];
}

class PlaceOrderSuccessState extends OrderState {
  @override
  List<Object> get props => [];
}

class PlaceOrderErrorState extends OrderState {
  final String message;
  const PlaceOrderErrorState(this.message);
  @override
  List<Object> get props => [message];
}
