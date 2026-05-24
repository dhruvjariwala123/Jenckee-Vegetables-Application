import 'package:equatable/equatable.dart';
import 'package:jenckee_vegetables_first_app/src/core/shared/entities/product_packet_size_entity.dart';
import '../../../product/domain/entities/product_entity.dart';
import '../../data/model/cart_product_model.dart'; // Adjust path if needed

class CartProductEntity extends Equatable {
  String id;
  String name;
  double price; // This is now the price of the product.
  String? imageUrl;
  String? description;
  bool? isAvailable;
  String? category;
  int quantity;
  String unit;
  double discountAmount;
  double discountPercentage; // New field
  double finalPrice; // New field
  List<ProductPacketSizeEntity> packetSizes;
  ProductPacketSizeEntity selectedPacketSize;

  CartProductEntity({
    required this.id,
    required this.name,
    required this.price, // Adjusted to use price
    required this.quantity,
    required this.unit,
    required this.discountAmount,
    required this.discountPercentage,
    required this.finalPrice,
    required this.packetSizes,
    required this.selectedPacketSize,
    this.imageUrl,
    this.description,
    this.isAvailable,
    this.category,
  });

  // Factory method to create CartProductEntity from CartProductModel
  factory CartProductEntity.fromCartProductModel(
      CartProductModel cartProductModel) {
    return CartProductEntity(
      id: cartProductModel.id,
      name: cartProductModel.name,
      price: cartProductModel.price, // This is now the price
      quantity: cartProductModel.quantity,
      unit: cartProductModel.unit,
      discountAmount: cartProductModel.discountAmount,
      discountPercentage: cartProductModel.discountPercentage,
      finalPrice: cartProductModel.finalPrice,
      imageUrl: cartProductModel.imageUrl,
      description: cartProductModel.description,
      isAvailable: cartProductModel.isAvailable,
      category: cartProductModel.category,
      packetSizes: cartProductModel.packetSizes
          .map(
            (e) => ProductPacketSizeEntity.fromModel(e),
          )
          .toList(),
      selectedPacketSize: ProductPacketSizeEntity.fromModel(
          cartProductModel.selectedPacketSize),
    );
  }

  // Factory method to create CartProductEntity from ProductEntity
  factory CartProductEntity.fromEntity(
      {required ProductEntity product,
      required int quantity,
      required String unit,
      required double discountAmount,
      double? discountPercentage, // New field
      required double finalPrice, // New field
      required ProductPacketSizeEntity selectedPacketSize}) {
    return CartProductEntity(
      id: product.id,
      name: product.name,
      price: product.price, // Adjusted to use price
      quantity: quantity,
      unit: unit,
      discountAmount: discountAmount,
      discountPercentage: product.discountPercentage,
      finalPrice: finalPrice,
      imageUrl: product.imageUrl,
      description: product.description,
      isAvailable: product.isAvailable,
      category: product.category,
      packetSizes: product.packetSizes,
      selectedPacketSize: selectedPacketSize,
    );
  }

  // Convert CartProductEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price, // Adjusted to use price
      'quantity': quantity,
      'unit': unit,
      'image_url': imageUrl,
      'description': description,
      'is_available': isAvailable,
      'category': category,
      'discount_amount': discountAmount,
      'discount_percentage': discountPercentage,
      'final_price': finalPrice,
      'packet_sizes': packetSizes.map((e) => e.toJson()).toList(),
      'selected_packet_size': selectedPacketSize.toJson(),
    };
  }

  // Create CartProductEntity from JSON
  factory CartProductEntity.fromJson(Map<String, dynamic> json) {
    return CartProductEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(), // Adjusted to use price
      quantity: json['quantity'] as int,
      unit: json['unit'] as String,
      imageUrl: json['image_url'] as String?,
      description: json['description'] as String?,
      isAvailable: json['is_available'] as bool?,
      category: json['category'] as String?,
      discountAmount: (json['discount_amount'] as num).toDouble(),
      discountPercentage: (json['discount_percentage'] as num).toDouble(),
      finalPrice: (json['final_price'] as num).toDouble(),
      packetSizes: (json['packet_sizes'] as List<dynamic>)
          .map((e) =>
              ProductPacketSizeEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      selectedPacketSize:
          ProductPacketSizeEntity.fromJson(json["selected_packet_size"]),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        price, // Adjusted to use price
        quantity,
        unit,
        imageUrl,
        description,
        isAvailable,
        category,
        discountAmount,
        discountPercentage,
        finalPrice,
        packetSizes,
      ];
}
