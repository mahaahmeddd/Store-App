import 'package:dartz/dartz.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';

abstract class HomeRepo {
  Future<Either<Faliuer, List<dynamic>>> getCategories();
  Future<Either<Faliuer, List<Product>>> getProductsbyCategories({
    required String categoryName,
  });
  Future<Either<Faliuer, List<Product>>> getAllProducts();
}
