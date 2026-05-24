import 'package:equatable/equatable.dart';
import '../../../../core/shared/models/product_packet_size_model.dart';

class ProductModel extends Equatable {
  final String id;
  final String name;
  final double price;
  final String? imageUrl;
  final String? description;
  final bool? isAvailable;
  final String? category;
  final List<ProductPacketSizeModel> packetSizes;
  final double discountPercentage; // New field for discount percentage
  final double finalPrice; // New field for final price

  const ProductModel({
    required this.id,
    required this.name,
    required this.price,
    this.imageUrl,
    this.description,
    this.isAvailable,
    this.category,
    required this.packetSizes,
    required this.discountPercentage,
    required this.finalPrice,
  });

  // Convert ProductModel to JSON
  Map<String, dynamic> toJson() {
    return {
      "id": id,
      "name": name,
      "price": price,
      "image_url": imageUrl,
      "description": description,
      "is_available": isAvailable,
      "category": category,
      "packet_sizes": packetSizes.map((e) => e.toJson()).toList(),
      "discount_percentage": discountPercentage,
      "final_price": finalPrice,
    };
  }

  // Create ProductModel from JSON
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as String,
      name: json['name'] as String,
      price: (json['price'] as num).toDouble(),
      imageUrl: json['image_url'] as String?,
      description: json['description'] as String?,
      isAvailable: json['is_available'] as bool?,
      category: json['category'] as String?,
      packetSizes: (json['packet_sizes'] as List<dynamic>)
          .map(
              (e) => ProductPacketSizeModel.fromJson(e as Map<String, dynamic>))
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
