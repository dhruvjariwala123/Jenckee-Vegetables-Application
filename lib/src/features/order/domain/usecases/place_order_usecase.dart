import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';

import '../repositories/order_repository.dart';

class PlaceOrderUsecase {
  final OrderRepository repository;

  PlaceOrderUsecase(this.repository);

  Future<void> call(OrderEntity orderEntity, String cartId) async {
    return await repository.placeOrder(orderEntity, cartId);
  }
}
