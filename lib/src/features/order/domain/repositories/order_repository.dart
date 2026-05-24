import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';

import '../entities/order_schedule_entity.dart';

abstract class OrderRepository {
  Future<OrderScheduleEntity?> getOrderSchedule(DateTime date);
  Future<void> placeOrder(OrderEntity orderEntity, String cartId);
}
