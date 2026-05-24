import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/uitls/show_normal_snackbar.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../cart/presentation/bloc/bloc/cart_bloc.dart';
import '../../../product/presentation/bloc/bloc/product_bloc.dart';
import '../../../product/presentation/widgets/product_card.dart';
import '../widgets/my_drawer.dart';

class HomeScreen extends StatefulWidget {
  final String userId;
  const HomeScreen({super.key, required this.userId});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  StreamSubscription? internetStream;

  @override
  void initState() {
    super.initState();
    context.read<ProductBloc>().add(FetchProductsEvent());
  }

  @override
  void dispose() {
    internetStream?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _scaffold();
  }

  Widget _scaffold() {
    return MultiBlocListener(
      listeners: [
        BlocListener<AuthBloc, AuthState>(listener: (context, state) {
          if (state is LogOutSuccessState) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              "/login",
              (route) => false,
            );
            print("Logout successful");
          }
          if (state is LogOutFailureState) {
            showNormalSnackBar(
              context: context,
              content: const Text("Log out failed"),
              backColor: Colors.red,
            );
          }
        }),
        BlocListener<CartBloc, CartState>(listener: (context, state) {
          if (state is AddProductToCartSuccessState) {
            showNormalSnackBar(
              context: context,
              content: const Text("Product added to cart!"),
              backColor: Colors.green,
            );
          }
          if (state is ProductAlreadyExistInCartState) {
            showNormalSnackBar(
              context: context,
              content: const Text("Product already exists in cart!"),
              backColor: Colors.red,
            );
          }
        }),
      ],
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Jenckee"),
          actions: [
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(context, "/cart");
              },
              child: Container(
                margin: const EdgeInsets.only(right: 15),
                decoration: BoxDecoration(
                  color: Colors.blueAccent, // Background color
                  shape: BoxShape.circle, // Circular shape
                ),
                child: Padding(
                  padding: const EdgeInsets.all(7.0), // Padding around icon
                  child: const Icon(
                    size: 22,
                    Icons.shopping_cart,
                    color: Colors.white, // Icon color
                  ),
                ),
              ),
            ),
          ],
        ),
        drawer: MyDrawer(showHome: true),
        body: BlocBuilder<ProductBloc, ProductState>(builder: (context, state) {
          if (state is ProductLoadingState) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is FetchProductsFailureState) {
            return Center(child: Text(state.errorMessage));
          } else if (state is FetchProductsSuccessState) {
            return SingleChildScrollView(
              padding: const EdgeInsets.only(left: 15, top: 5),
              child: Wrap(
                spacing: 8, // Space between cards
                runSpacing: 10, // Space between lines
                children: state.products.map((product) {
                  return ProductCard(
                    product: product,
                    userId: widget.userId,
                  );
                }).toList(),
              ),
            );
          } else {
            return const Center(child: Text("No products available."));
          }
        }),
      ),
    );
  }
}
