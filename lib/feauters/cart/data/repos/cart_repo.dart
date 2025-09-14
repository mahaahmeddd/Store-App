import 'package:dartz/dartz.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/feauters/cart/data/models/cart/cart.dart';

abstract class CartRepo {
  Future<Either<Faliuer, List<Cart>>> getCartItems();
}
