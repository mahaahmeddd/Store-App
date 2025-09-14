import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:storeapp/feauters/cart/data/models/cart/cart.dart';
import 'package:storeapp/feauters/cart/data/repos/cart_repo.dart';

part 'cart_items_state.dart';

class CartItemsCubit extends Cubit<CartItemsState> {
  CartItemsCubit(this._cartRepo) : super(CartItemsInitial());
  CartRepo _cartRepo;
  Future<void> getCartItems() async {
    emit(CartItemsLoading());
    final result = await _cartRepo.getCartItems();
    result.fold(
      (failuer) => emit(CartItemsFailuer(errMessage: failuer.errorMessage)),
      (cartItems) => emit(CartItemsSuccess(cartItems: cartItems)),
    );
  }
}
