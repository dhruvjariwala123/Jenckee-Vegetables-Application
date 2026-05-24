part of 'order_bloc.dart';

sealed class OrderEvent extends Equatable {
  const OrderEvent();

  @override
  List<Object> get props => [];
}

class FetchOrderScheduleEvent extends OrderEvent {
  final DateTime date;

  const FetchOrderScheduleEvent(this.date);

  @override
  List<Object> get props => [date];
}

class PlaceOrderEvent extends OrderEvent {
  OrderEntity orderEntity;
  String cartId;
  PlaceOrderEvent(this.orderEntity, this.cartId);

  @override
  List<Object> get props => [orderEntity];
}
