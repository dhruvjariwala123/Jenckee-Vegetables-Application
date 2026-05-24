import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';

import '../model/product_model.dart';

class ProductRemoteDataSource {
  final FirebaseFirestore firebaseFirestore;

  ProductRemoteDataSource({required this.firebaseFirestore});

  Future<Either<Exception, List<ProductModel>>> fetchProducts() async {
    try {
      QuerySnapshot querySnapshot =
          await firebaseFirestore.collection('products').get();
      List<ProductModel> products = querySnapshot.docs.map((doc) {
        return ProductModel.fromJson(doc.data() as Map<String, dynamic>);
      }).toList();
      return Right(products);
    } on FirebaseException catch (e) {
      return Left(e);
    }
  }
}
