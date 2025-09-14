part of 'cart_items_cubit.dart';

sealed class CartItemsState extends Equatable {
  const CartItemsState();

  @override
  List<Object> get props => [];
}

final class CartItemsInitial extends CartItemsState {}

final class CartItemsLoading extends CartItemsState {}

final class CartItemsFailuer extends CartItemsState {
  final String errMessage;

  const CartItemsFailuer({required this.errMessage});
}

final class CartItemsSuccess extends CartItemsState {
  final List<Cart> cartItems;

  const CartItemsSuccess({required this.cartItems});
}
