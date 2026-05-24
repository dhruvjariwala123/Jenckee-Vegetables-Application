import 'package:jenckee_vegetables_first_app/src/features/cart/data/data_source/cart_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';
import '../../domain/entities/order_schedule_entity.dart';
import '../../domain/repositories/order_repository.dart';
import '../data_source/order_data_source.dart';
import '../model/order_model.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderDataSource dataSource;
  final CartRemoteDataSource cartRemoteDataSource;

  OrderRepositoryImpl({
    required this.dataSource,
    required this.cartRemoteDataSource,
  });

  @override
  Future<OrderScheduleEntity?> getOrderSchedule(DateTime date) async {
    return await dataSource.getOrderSchedule(date);
  }

  @override
  Future<void> placeOrder(OrderEntity orderEntity, String cartId) async {
    await dataSource.placeOrder(OrderModel.fromEntity(orderEntity));
    await cartRemoteDataSource.clearCart(cartId);
  }
}
