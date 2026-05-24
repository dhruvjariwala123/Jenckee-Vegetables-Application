import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:jenckee_vegetables_first_app/src/features/cart/presentation/widgets/cart_product_card.dart';
import '../../../../core/service_locator.dart';
import '../../../order/presentation/pages/order_screen.dart';
import '../../../user/domain/usecases/fetch_local_user_info_usecase.dart';
import '../../domain/entities/cart_entity.dart';
import '../bloc/bloc/cart_bloc.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({Key? key}) : super(key: key);

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  Future<String?> getUserId() async {
    final result =
        await ServiceManager.sl<FetchLocalUserInfoUsecase>().execute();
    return result.fold((l) => null, (r) => r.id);
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('My Cart'),
      ),
      body: FutureBuilder(
        future: getUserId(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasData && snapshot.data != null) {
            BlocProvider.of<CartBloc>(context)
                .add(FetchCartEvent(userId: snapshot.data!));
            return BlocConsumer<CartBloc, CartState>(
              listener: (context, state) {
                if (state is DeleteProductFromCartSuccessState) {
                  BlocProvider.of<CartBloc>(context)
                      .add(FetchCartEvent(userId: snapshot.data!));
                }
              },
              builder: (context, state) {
                if (state is CartLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is FetchCartSuccessState) {
                  return _buildCartList(state.cart, snapshot.data!);
                } else if (state is CartFailureState) {
                  return Center(child: Text(state.errorMessage));
                } else {
                  return const Center(child: Text('No items in the cart.'));
                }
              },
            );
          } else {
            WidgetsBinding.instance.addPostFrameCallback((_) {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/login',
                (route) => false,
              );
            });
            return const SizedBox();
          }
        },
      ),
    );
  }

  Widget _buildCartList(CartEntity cart, String userId) {
    if (cart.products.isEmpty) {
      return const Center(child: Text('Your cart is empty.'));
    }
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: cart.products
                  .map((product) => CartProductCard(
                        userId: userId,
                        cartProduct: product,
                        cart: cart,
                      ))
                  .toList(),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        OrderScreen(cart: cart, userId: userId),
                  ),
                );
              },
              child: const Text('Checkout'),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  // void _placeOrder(BuildContext context, String userId, CartEntity cart) {
  //   // Logic to handle placing the order (e.g., calling Bloc or API)
  //   BlocProvider.of<CartBloc>(context).add(
  //     PlaceOrderEvent(userId: userId, cart: cart),
  //   );

  //   // Show confirmation message
  //   ScaffoldMessenger.of(context).showSnackBar(
  //     const SnackBar(content: Text('Order placed successfully!')),
  //   );
  // }
}
