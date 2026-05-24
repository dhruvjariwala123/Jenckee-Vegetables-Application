import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/data/model/order_model.dart';

class OrderEntity {
  final String id;
  final String userId;
  final String orderDate;
  final List<CartProductEntity> products;
  final double totalAmount;
  final double grossAmount;
  final double discount;
  final String paymentStatus;
  final String status;

  OrderEntity({
    required this.id,
    required this.userId,
    required this.orderDate,
    required this.products,
    required this.totalAmount,
    required this.grossAmount,
    required this.discount,
    required this.paymentStatus,
    required this.status,
  });

  // Create an OrderEntity from JSON
  factory OrderEntity.fromJson(Map<String, dynamic> json) {
    return OrderEntity(
      id: json['id'],
      userId: json['user_id'],
      orderDate: json['order_date'],
      products: List<CartProductEntity>.from(
        json['products'].map((product) => CartProductEntity.fromJson(product)),
      ),
      totalAmount: json['total_amount']?.toDouble() ?? 0.0,
      grossAmount: json['gross_amount']?.toDouble() ?? 0.0,
      discount: json['discount']?.toDouble() ?? 0.0,
      paymentStatus: json['payment_status'],
      status: json['status'],
    );
  }

  // Convert OrderEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'order_date': orderDate,
      'products': products.map((product) => product.toJson()).toList(),
      'total_amount': totalAmount,
      'gross_amount': grossAmount,
      'discount': discount,
      'payment_status': paymentStatus,
      'status': status,
    };
  }

  // Create OrderEntity from OrderModel
  factory OrderEntity.fromModel(OrderModel model) {
    return OrderEntity(
      id: model.id,
      userId: model.userId,
      orderDate: model.orderDate,
      products: model.products
          .map((product) => CartProductEntity.fromCartProductModel(product))
          .toList(),
      totalAmount: model.totalAmount,
      grossAmount: model.grossAmount,
      discount: model.discount,
      paymentStatus: model.paymentStatus,
      status: model.status,
    );
  }
}
