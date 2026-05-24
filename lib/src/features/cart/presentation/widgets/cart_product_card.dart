import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_entity.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/domain/entities/cart_product_entity.dart';
import '../bloc/bloc/cart_bloc.dart';

class CartProductCard extends StatefulWidget {
  final CartProductEntity cartProduct;
  final String userId;
  final CartEntity cart;

  CartProductCard({
    super.key,
    required this.userId,
    required this.cartProduct,
    required this.cart,
  });

  @override
  State<CartProductCard> createState() => _CartProductCardState();
}

class _CartProductCardState extends State<CartProductCard> {
  @override
  Widget build(BuildContext context) {
    // Check if the screen size is desktop or mobile
    bool isDesktop = MediaQuery.of(context).size.width > 600;

    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Center(
        child: Container(
          constraints: BoxConstraints(
            maxWidth: isDesktop
                ? 600
                : double.infinity, // Set a max width for desktop
          ),
          child: Card(
            child: ListTile(
              leading: widget.cartProduct.imageUrl != null
                  ? Image.network(
                      widget.cartProduct.imageUrl!,
                      width: 50, // Set a fixed width for the image
                      height: 50, // Set a fixed height for the image
                      fit: BoxFit.cover, // Cover the entire area
                    )
                  : const Icon(Icons.shopping_bag),
              title: Text(widget.cartProduct.name),
              subtitle: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'Price: ₹${widget.cartProduct.finalPrice}',
                  ),
                  widget.cartProduct.discountAmount <= 0
                      ? SizedBox()
                      : Text(
                          "You save: ₹${widget.cartProduct.discountAmount}",
                          style: const TextStyle(color: Colors.green),
                        ),
                  Text(
                    '${widget.cartProduct.selectedPacketSize.quantity * widget.cartProduct.selectedPacketSize.selectedCount} ${widget.cartProduct.selectedPacketSize.unit}',
                  ),
                ],
              ),
              trailing: IconButton(
                icon: const Icon(Icons.remove_shopping_cart),
                onPressed: () {
                  BlocProvider.of<CartBloc>(context).add(
                    DeleteProductFromCartEvent(
                      userId: widget.userId,
                      productId: widget.cartProduct.id,
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
