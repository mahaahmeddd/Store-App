import 'package:dartz/dartz.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/core/utils/api_service.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';
import 'package:storeapp/feauters/home/data/repos/home_repo.dart';

class HomeRepoImpl implements HomeRepo {
  ApiService apiService;
  HomeRepoImpl(this.apiService);
  @override
  Future<Either<Faliuer, List<Product>>> getAllProducts() async {
    try {
      final data = await apiService.get(endPoint: 'products');

      final products = (data as List)
          .map((json) => Product.fromJson(json))
          .toList();
      return right(products);
    } on Exception catch (e) {
      return left(ServerFaliuer(e.toString()));
    }
  }

  @override
  Future<Either<Faliuer, List>> getCategories() async {
    try {
      final data = await apiService.get(endPoint: 'products/categories');

      final categories = data as List<dynamic>;
      return right(categories);
    } on Exception catch (e) {
      return left(ServerFaliuer(e.toString()));
    }
  }

  @override
  Future<Either<Faliuer, List<Product>>> getProductsbyCategories({
    required String categoryName,
  }) async {
    try {
      final data = await apiService.get(
        endPoint: 'products/category/$categoryName',
      );

      final products = (data as List)
          .map((json) => Product.fromJson(json))
          .toList();

      return right(products);
    } on Exception catch (e) {
      return left(ServerFaliuer(e.toString()));
    }
  }
}
