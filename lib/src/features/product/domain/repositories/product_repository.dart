import 'package:dartz/dartz.dart';
import '../entities/product_entity.dart';

abstract class ProductRepository {
  Future<Either<Exception, List<ProductEntity>>> fetchProducts();
  // Future<Either<Exception, ProductEntity>> fetchProductById(
  //     {required String id});
  // Future<Either<Exception, void>> addProduct({
  //   required String name,
  //   required double price,
  //   String? imageUrl,
  //   String? description,
  //   bool? isAvailable,
  //   String? category,
  // });
  // Future<Either<Exception, void>> updateProduct(ProductEntity product);
  // Future<Either<Exception, void>> deleteProduct({required String id});
}
