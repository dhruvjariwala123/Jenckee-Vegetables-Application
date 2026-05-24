import 'package:dartz/dartz.dart';

import '../../domain/entities/product_entity.dart';
import '../../domain/repositories/product_repository.dart';
import '../data_source/product_remote_data_source.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl({required this.remoteDataSource});

  @override
  Future<Either<Exception, List<ProductEntity>>> fetchProducts() async {
    final result = await remoteDataSource.fetchProducts();
    return result.fold(
      (left) => Left(left),
      (right) {
        // Map ProductModel to ProductEntity
        List<ProductEntity> entities = right.map((product) {
          return ProductEntity.fromProductModel(product);
        }).toList();
        return Right(entities);
      },
    );
  }
}
