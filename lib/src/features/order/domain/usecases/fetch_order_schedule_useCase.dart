import '../entities/order_schedule_entity.dart';
import '../repositories/order_repository.dart';

class FetchOrderScheduleUseCase {
  final OrderRepository repository;

  FetchOrderScheduleUseCase(this.repository);

  Future<OrderScheduleEntity?> call(DateTime date) async {
    return await repository.getOrderSchedule(date);
  }
}
