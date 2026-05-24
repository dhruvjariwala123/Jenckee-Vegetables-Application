import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class OrderScheduleEntity extends Equatable {
  final String orderDate; // Now String
  final String timeline; // Changed from TimeOfDay to String
  final String deliveryDateBeforeTimeline; // Now String
  final String deliveryDateAfterTimeline; // Now String

  const OrderScheduleEntity({
    required this.orderDate, // Update constructor parameter type
    required this.timeline,
    required this.deliveryDateBeforeTimeline,
    required this.deliveryDateAfterTimeline,
  });

  @override
  List<Object?> get props => [
        orderDate, // Update to reflect String type
        timeline, // Update to reflect String type
        deliveryDateBeforeTimeline, // Update to reflect String type
        deliveryDateAfterTimeline, // Update to reflect String type
      ];
}
