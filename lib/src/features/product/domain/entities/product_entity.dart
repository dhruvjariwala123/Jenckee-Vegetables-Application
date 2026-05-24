import 'package:equatable/equatable.dart';
import 'package:jenckee_vegetables_first_app/src/core/shared/entities/product_packet_size_entity.dart';
import '../../data/model/product_model.dart';

class ProductEntity extends Equatable {
  String id;
  String name;
  double price;
  String? imageUrl;
  String? description;
  bool? isAvailable;
  String? category;
  List<ProductPacketSizeEntity> packetSizes;
  double discountPercentage; // New field
  double finalPrice; // New field

  ProductEntity({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.description,
    this.isAvailable,
    this.category,
    this.packetSizes = const [],
    required this.discountPercentage,
    required this.finalPrice,
  });

  // Factory method to create ProductEntity from ProductModel
  factory ProductEntity.fromProductModel(ProductModel productModel) {
    return ProductEntity(
      id: productModel.id,
      name: productModel.name,
      price: productModel.price,
      imageUrl: productModel.imageUrl,
      description: productModel.description,
      isAvailable: productModel.isAvailable,
      category: productModel.category,
      packetSizes: productModel.packetSizes
          .map((e) => ProductPacketSizeEntity.fromModel(e))
          .toList(),
      discountPercentage: productModel.discountPercentage,
      finalPrice: productModel.finalPrice,
    );
  }

  // Convert ProductEntity to JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'price': price,
      'image_url': imageUrl,
      'description': description,
      'is_available': isAvailable,
      'category': category,
      'packet_sizes': packetSizes.map((e) => e.toJson()).toList(),
      'discount_percentage': discountPercentage,
      'final_price': finalPrice,
    };
  }

  // Factory method to create ProductEntity from JSON
  factory ProductEntity.fromJson(Map<String, dynamic> json) {
    return ProductEntity(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      description: json['description'] as String?,
      isAvailable: json['is_available'] as bool?,
      category: json['category'] as String?,
      packetSizes: (json['packet_sizes'] as List<dynamic>)
          .map((e) =>
              ProductPacketSizeEntity.fromJson(e as Map<String, dynamic>))
          .toList(),
      discountPercentage: (json['discount_percentage'] as num).toDouble(),
      finalPrice: (json['final_price'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [
        id,
        name,
        price,
        imageUrl,
        description,
        isAvailable,
        category,
        packetSizes,
        discountPercentage,
        finalPrice,
      ];
}
