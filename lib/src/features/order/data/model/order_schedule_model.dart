import 'package:flutter/material.dart';
import '../../domain/entities/order_schedule_entity.dart';

class OrderScheduleModel extends OrderScheduleEntity {
  const OrderScheduleModel({
    required super.orderDate, // Now String
    required super.timeline, // Change TimeOfDay to String
    required super.deliveryDateBeforeTimeline, // Now String
    required super.deliveryDateAfterTimeline, // Now String
  });

  factory OrderScheduleModel.fromJson(Map<String, dynamic> json) {
    return OrderScheduleModel(
      orderDate: json['order_date'] as String, // Ensure this is a String
      timeline: json['timeline'] as String, // Ensure this is a String
      deliveryDateBeforeTimeline: json['delivery_date_before_timeline']
          as String, // Ensure this is a String
      deliveryDateAfterTimeline: json['delivery_date_after_timeline']
          as String, // Ensure this is a String
    );
  }
}
