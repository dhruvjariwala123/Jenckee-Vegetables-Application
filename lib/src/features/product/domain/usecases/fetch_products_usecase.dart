import 'package:dartz/dartz.dart';
import '../entities/product_entity.dart';
import '../repositories/product_repository.dart';

class FetchProductsUsecase {
  final ProductRepository productRepository;

  FetchProductsUsecase(this.productRepository);

  Future<Either<Exception, List<ProductEntity>>> execute() {
    return productRepository.fetchProducts();
  }
}
