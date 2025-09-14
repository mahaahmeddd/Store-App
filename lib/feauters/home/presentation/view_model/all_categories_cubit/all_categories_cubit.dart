import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:storeapp/feauters/home/data/repos/home_repo.dart';

part 'all_categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit(this._homeRepo) : super(CategoriesInitial());
  final HomeRepo _homeRepo;

  Future<void> getAllCategories() async {
    emit(CategoriesLoading());
    final result = await _homeRepo.getCategories();

    result.fold(
      (failuer) => emit(CategoriesFailuer(errMessage: failuer.errorMessage)),
      (categories) => emit(CategoriesSuccess(categories: categories)),
    );
  }
}
