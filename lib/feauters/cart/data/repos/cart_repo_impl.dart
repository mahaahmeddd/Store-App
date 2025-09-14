import 'package:dartz/dartz.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/core/utils/api_service.dart';
import 'package:storeapp/feauters/cart/data/models/cart/cart.dart';
import 'package:storeapp/feauters/cart/data/repos/cart_repo.dart';

class CartRepoImpl implements CartRepo {
  ApiService apiService;
  CartRepoImpl(this.apiService);

  @override
  Future<Either<Faliuer, List<Cart>>> getCartItems() async {
    try {
      final data = await apiService.get(endPoint: 'carts');

      final cartItems = (data as List)
          .map((json) => Cart.fromJson(json))
          .toList();

      return right(cartItems);
    } on Exception catch (e) {
      return left(ServerFaliuer(e.toString()));
    }
  }
}
