import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/shared/entities/product_packet_size_entity.dart';
import '../../../cart/domain/entities/cart_product_entity.dart';
import '../../../cart/presentation/bloc/bloc/cart_bloc.dart';
import '../../domain/entities/product_entity.dart';

class ProductCard extends StatefulWidget {
  final ProductEntity product;
  final String userId;

  const ProductCard({
    Key? key,
    required this.product,
    required this.userId,
  }) : super(key: key);

  @override
  _ProductCardState createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  late ProductPacketSizeEntity selectedPacket;

  @override
  void initState() {
    super.initState();
    selectedPacket = widget.product.packetSizes[0];
  }

  @override
  Widget build(BuildContext context) {
    bool isDesktop = MediaQuery.of(context).size.width > 600 ? true : false;
    double? TextFieldMaxSize = isDesktop ? 550 : null;
    return SizedBox(
      // width: 200,
      width: 148,
      child: Stack(
        children: [
          Card(
            elevation: 4,
            // margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 15),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(10),
            ),
            child: Padding(
              padding: const EdgeInsets.all(10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      widget.product.imageUrl ?? '',
                      height: 120,
                      width: 120,
                      fit: BoxFit.cover,
                    ),
                  ),
                  const SizedBox(height: 10),
                  // Product Name
                  Text(widget.product.name,
                      style: const TextStyle(fontSize: 18)),
                  const SizedBox(height: 5),
                  // Price with dashed style
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        '₹${widget.product.finalPrice.toStringAsFixed(0)}',
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.green,
                        ),
                      ),
                      SizedBox(
                        width: 8,
                      ),
                      // Original price (dashed)
                      widget.product.discountPercentage != 0
                          ? Expanded(
                              child: Text(
                                '₹${widget.product.price.toStringAsFixed(0)}',
                                style: const TextStyle(
                                  fontSize: 14,
                                  fontWeight: FontWeight.bold,
                                  decoration: TextDecoration.lineThrough,
                                  color: Colors.grey,
                                ),
                              ),
                            )
                          : SizedBox(),
                      // Final price
                    ],
                  ),
                  const SizedBox(height: 15),
                  widget.product.isAvailable == true
                      ? Column(
                          children: [
                            DropdownButton<ProductPacketSizeEntity>(
                              value: selectedPacket,
                              onChanged: (ProductPacketSizeEntity? newValue) {
                                if (newValue != null) {
                                  setState(() => selectedPacket = newValue);
                                }
                              },
                              items: widget.product.packetSizes.map((packet) {
                                return DropdownMenuItem(
                                  value: packet,
                                  child:
                                      Text('${packet.quantity} ${packet.unit}'),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                            selectedPacket.selectedCount <
                                    selectedPacket.minOrderCount
                                ? Center(
                                    child: ElevatedButton(
                                      onPressed: () {
                                        setState(() {
                                          selectedPacket.selectedCount++;
                                        });
                                      },
                                      child: const Text('Add'),
                                    ),
                                  )
                                : Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.remove),
                                        onPressed: () {
                                          setState(() {
                                            selectedPacket.selectedCount--;
                                          });
                                        },
                                      ),
                                      Text(
                                        '${selectedPacket.selectedCount}',
                                        style: const TextStyle(
                                            fontSize: 20,
                                            fontWeight: FontWeight.bold),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.add),
                                        onPressed: () {
                                          setState(() {
                                            selectedPacket.selectedCount++;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                            const SizedBox(height: 10),
                            selectedPacket.selectedCount >=
                                    selectedPacket.minOrderCount
                                ? ElevatedButton(
                                    onPressed: () {
                                      double finalAmount;
                                      double discountAmount;

                                      if (selectedPacket.unit == "gram") {
                                        finalAmount = (selectedPacket.quantity *
                                                selectedPacket.selectedCount *
                                                widget.product.finalPrice) /
                                            1000;
                                        discountAmount = widget.product.price *
                                            widget.product.discountPercentage /
                                            100 *
                                            selectedPacket.quantity *
                                            selectedPacket.selectedCount /
                                            1000;
                                      } else {
                                        finalAmount = selectedPacket.quantity *
                                            selectedPacket.selectedCount *
                                            widget.product.finalPrice;
                                        discountAmount = widget.product.price *
                                            widget.product.discountPercentage /
                                            100 *
                                            selectedPacket.quantity *
                                            selectedPacket.selectedCount;
                                      }
                                      final newProduct =
                                          CartProductEntity.fromEntity(
                                        product: widget.product,
                                        quantity: selectedPacket.quantity *
                                            selectedPacket.selectedCount,
                                        unit: selectedPacket.unit,
                                        discountAmount: discountAmount,
                                        selectedPacketSize: selectedPacket,
                                        finalPrice: finalAmount,
                                      );

                                      BlocProvider.of<CartBloc>(context).add(
                                        AddProductToCartEvent(
                                          userId: widget.userId,
                                          newProduct: newProduct,
                                        ),
                                      );
                                    },
                                    child: const Text('Add to Cart'),
                                  )
                                : SizedBox(),
                          ],
                        )
                      : Text(
                          "Out of Stock",
                          style: TextStyle(
                              color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                ],
              ),
            ),
          ),
          widget.product.discountPercentage == 0
              ? SizedBox()
              : Positioned(
                  top: 12,
                  right: 15,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                    decoration: BoxDecoration(
                        color: Colors.green,
                        borderRadius: BorderRadius.circular(5)),
                    child: Text(
                      "${widget.product.discountPercentage}% off",
                      style: TextStyle(color: Colors.white, fontSize: 11),
                    ),
                  ),
                )
        ],
      ),
    );
  }
}
