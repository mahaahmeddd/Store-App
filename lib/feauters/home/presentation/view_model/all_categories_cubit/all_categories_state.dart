part of 'all_categories_cubit.dart';

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object> get props => [];
}

final class CategoriesInitial extends CategoriesState {}

final class CategoriesLoading extends CategoriesState {}

final class CategoriesFailuer extends CategoriesState {
  final String errMessage;

  const CategoriesFailuer({required this.errMessage});
}

final class CategoriesSuccess extends CategoriesState {
  final List<dynamic> categories;

  const CategoriesSuccess({required this.categories});
}
