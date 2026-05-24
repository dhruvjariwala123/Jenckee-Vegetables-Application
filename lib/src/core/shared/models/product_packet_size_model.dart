import 'package:equatable/equatable.dart';

import '../entities/product_packet_size_entity.dart';

class ProductPacketSizeModel extends Equatable {
  int quantity;
  String unit;
  int minOrderCount;
  int maxOrderCount;
  int selectedCount;

  ProductPacketSizeModel({
    required this.quantity,
    required this.unit,
    required this.minOrderCount,
    required this.maxOrderCount,
    required this.selectedCount,
  });

  // Convert ProductPacketSizeModel to JSON
  Map<String, dynamic> toJson() {
    return {
      "quantity": quantity,
      "unit": unit,
      "min_order_count": minOrderCount,
      "max_order_count": maxOrderCount,
      "selected_count": selectedCount,
    };
  }

  // Create ProductPacketSizeModel from JSON
  factory ProductPacketSizeModel.fromJson(Map<String, dynamic> json) {
    return ProductPacketSizeModel(
      quantity: json['quantity'] as int,
      unit: json['unit'] as String,
      minOrderCount: json['min_order_count'] as int,
      maxOrderCount: json['max_order_count'] as int,
      selectedCount: json['selected_count'] as int,
    );
  }
  factory ProductPacketSizeModel.fromEntity(ProductPacketSizeEntity entity) {
    return ProductPacketSizeModel(
      quantity: entity.quantity,
      unit: entity.unit,
      minOrderCount: entity.minOrderCount,
      maxOrderCount: entity.maxOrderCount,
      selectedCount: entity.selectedCount,
    );
  }
  @override
  List<Object?> get props => [
        quantity,
        unit,
        minOrderCount,
        maxOrderCount,
        selectedCount,
      ];
}
