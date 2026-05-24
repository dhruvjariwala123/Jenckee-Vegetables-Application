import '../../../../core/shared/models/product_packet_size_model.dart';
import '../../domain/entities/cart_product_entity.dart';
import '../../../product/data/model/product_model.dart';

class CartProductModel extends ProductModel {
  final int quantity;
  final String unit;
  final double discountAmount;
  @override
  final double discountPercentage; // New field
  @override
  final double finalPrice; // New field
  ProductPacketSizeModel selectedPacketSize;

  CartProductModel({
    required super.id,
    required super.name,
    required super.price, // Use price instead of totalAmount
    required this.quantity,
    required this.unit,
    required this.discountAmount,
    required this.discountPercentage,
    required this.finalPrice,
    required this.selectedPacketSize,
    super.imageUrl,
    super.description,
    super.isAvailable,
    super.category,
    List<ProductPacketSizeModel>? packetSizes,
  }) : super(
          packetSizes: packetSizes ?? [],
          finalPrice: finalPrice,
          discountPercentage: discountPercentage,
        );

  // Convert CartProductModel to JSON
  @override
  Map<String, dynamic> toJson() {
    final json = super.toJson(); // Reuse ProductModel's toJson method
    json.addAll({
      "quantity": quantity,
      "unit": unit,
      "discount_amount": discountAmount,
      "discount_percentage": discountPercentage,
      "final_price": finalPrice,
      "selected_packet_size": selectedPacketSize.toJson(),
    });
    return json;
  }

  // Create CartProductModel from JSON
  factory CartProductModel.fromJson(Map<String, dynamic> json) {
    return CartProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(), // Adjusted to use price
      quantity: json['quantity'] as int,
      unit: json['unit'] as String,
      discountAmount: (json['discount_amount'] as num).toDouble(),
      discountPercentage: (json['discount_percentage'] as num).toDouble(),
      finalPrice: (json['final_price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      description: json['description'] as String?,
      isAvailable: json['is_available'] as bool?,
      category: json['category'] as String?,
      packetSizes: (json['packet_sizes'] as List<dynamic>?)
              ?.map((e) =>
                  ProductPacketSizeModel.fromJson(e as Map<String, dynamic>))
              .toList() ??
          [],
      selectedPacketSize:
          ProductPacketSizeModel.fromJson(json["selected_packet_size"]),
    );
  }

  // Factory method to create CartProductModel from CartProductEntity
  factory CartProductModel.fromEntity(CartProductEntity entity) {
    return CartProductModel(
      id: entity.id,
      name: entity.name,
      price: entity.price, // Adjusted to use price
      imageUrl: entity.imageUrl,
      description: entity.description,
      isAvailable: entity.isAvailable,
      category: entity.category,
      quantity: entity.quantity,
      unit: entity.unit,
      discountAmount: entity.discountAmount,
      discountPercentage: entity.discountPercentage,
      finalPrice: entity.finalPrice,
      packetSizes: entity.packetSizes
          .map((e) => ProductPacketSizeModel.fromEntity(e))
          .toList(),
      selectedPacketSize:
          ProductPacketSizeModel.fromEntity(entity.selectedPacketSize),
    );
  }
}
