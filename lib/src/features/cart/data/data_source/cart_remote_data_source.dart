import 'package:cloud_firestore/cloud_firestore.dart';

import '../model/cart_model.dart';

class CartRemoteDataSource {
  final FirebaseFirestore firestore;

  CartRemoteDataSource({required this.firestore});

  Future<void> createCart(CartModel cartModel) async {
    await firestore
        .collection('carts')
        .doc(cartModel.id)
        .set(cartModel.toJson());
  }

  Future<void> updateCart(CartModel cartModel) async {
    try {
      await firestore
          .collection('carts')
          .doc(cartModel.id)
          .update(cartModel.toJson());
    } catch (e) {
      rethrow; // Optionally rethrow the error if needed
    }
  }

  Future<CartModel> fetchCart(String userId) async {
    final cartDoc = await firestore
        .collection('carts')
        .where('user_id', isEqualTo: userId)
        .limit(1)
        .get();
    if (cartDoc.docs.isNotEmpty) {
      return CartModel.fromJson(cartDoc.docs.first.data());
    } else {
      throw Exception('Cart not found');
    }
  }

  Future<void> clearCart(String cartId) async {
    try {
      await firestore
          .collection('carts')
          .doc(cartId)
          .update({'products': []}); // Set the products array to an empty list
    } catch (e) {
      rethrow; // Optionally rethrow the error if needed
    }
  }
}
