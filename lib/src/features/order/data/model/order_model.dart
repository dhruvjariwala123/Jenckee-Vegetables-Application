import 'package:jenckee_vegetables_first_app/src/features/cart/data/model/cart_product_model.dart';
import 'package:jenckee_vegetables_first_app/src/features/order/domain/entities/order_entity.dart';

class OrderModel {
  final String id;
  final String userId;
  final String orderDate;
  final List<CartProductModel> products;
  final double totalAmount;
  final double grossAmount;
  final double discount;
  final String paymentStatus;
  final String status;

  OrderModel({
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

  // Create an OrderModel from JSON
  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'],
      userId: json['user_id'],
      orderDate: json['order_date'],
      products: List<CartProductModel>.from(
        json['products'].map((product) => CartProductModel.fromJson(product)),
      ),
      totalAmount: json['total_amount']?.toDouble() ?? 0.0,
      grossAmount: json['gross_amount']?.toDouble() ?? 0.0,
      discount: json['discount']?.toDouble() ?? 0.0,
      paymentStatus: json['payment_status'],
      status: json['status'],
    );
  }

  // Convert OrderModel to JSON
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

  // Create OrderModel from OrderEntity
  factory OrderModel.fromEntity(OrderEntity entity) {
    return OrderModel(
      id: entity.id,
      userId: entity.userId,
      orderDate: entity.orderDate,
      products: entity.products
          .map((product) => CartProductModel.fromEntity(product))
          .toList(),
      totalAmount: entity.totalAmount,
      grossAmount: entity.grossAmount,
      discount: entity.discount,
      paymentStatus: entity.paymentStatus,
      status: entity.status,
    );
  }
}
