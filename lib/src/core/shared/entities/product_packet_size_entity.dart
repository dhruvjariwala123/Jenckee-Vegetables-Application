import 'package:equatable/equatable.dart';
import '../models/product_packet_size_model.dart';

class ProductPacketSizeEntity extends Equatable {
  final int quantity;
  final String unit;
  final int minOrderCount;
  final int maxOrderCount;
  int selectedCount;

  ProductPacketSizeEntity({
    required this.quantity,
    required this.unit,
    required this.minOrderCount,
    required this.maxOrderCount,
    required this.selectedCount,
  });

  // Factory method to create ProductPacketSizeEntity from ProductPacketSizeModel
  factory ProductPacketSizeEntity.fromModel(
      ProductPacketSizeModel packetSizeModel) {
    return ProductPacketSizeEntity(
      quantity: packetSizeModel.quantity,
      unit: packetSizeModel.unit,
      minOrderCount: packetSizeModel.minOrderCount,
      maxOrderCount: packetSizeModel.maxOrderCount,
      selectedCount: packetSizeModel.selectedCount,
    );
  }

  // Factory method to create ProductPacketSizeEntity from JSON
  factory ProductPacketSizeEntity.fromJson(Map<String, dynamic> json) {
    return ProductPacketSizeEntity(
      quantity: json['quantity'] as int,
      unit: json['unit'] as String,
      minOrderCount: json['min_order_count'] as int,
      maxOrderCount: json['max_order_count'] as int,
      selectedCount: json['selected_count'] as int,
    );
  }
  // Convert ProductPacketSizeEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'quantity': quantity,
      'unit': unit,
      'min_order_count': minOrderCount,
      'max_order_count': maxOrderCount,
      'selected_count': selectedCount,
    };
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
