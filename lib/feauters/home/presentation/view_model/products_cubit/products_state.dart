part of 'products_cubit.dart';

sealed class ProductsState extends Equatable {
  const ProductsState();

  @override
  List<Object> get props => [];
}

final class ProductsInitial extends ProductsState {}

final class ProductsLoading extends ProductsState {}

final class ProductsFailuer extends ProductsState {
  final String errMessage;

  const ProductsFailuer({required this.errMessage});
}

final class ProductsSuccess extends ProductsState {
  final List<Product> products;

  const ProductsSuccess({required this.products});
}
