import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:storeapp/feauters/home/data/models/product/product.dart';
import 'package:storeapp/feauters/home/data/repos/home_repo.dart';

part 'products_state.dart';

class ProductsCubit extends Cubit<ProductsState> {
  ProductsCubit(this._homeRepo) : super(ProductsInitial());
  final HomeRepo _homeRepo;

  List<Product> _originalProducts = [];
  List<Product> _filteredProducts = [];

  Future<void> getAllProducts() async {
    emit(ProductsLoading());
    final result = await _homeRepo.getAllProducts();
    result.fold(
      (failure) => emit(ProductsFailuer(errMessage: failure.errorMessage)),
      (products) {
        _originalProducts = List<Product>.from(products);
        _filteredProducts = List<Product>.from(products);
        emit(ProductsSuccess(products: _filteredProducts));
      },
    );
  }

  Future<void> getProductsByCategory({required String categoryName}) async {
    emit(ProductsLoading());
    final result = await _homeRepo.getProductsbyCategories(
      categoryName: categoryName,
    );
    result.fold(
      (failure) => emit(ProductsFailuer(errMessage: failure.errorMessage)),
      (products) {
        _originalProducts = List<Product>.from(products);
        _filteredProducts = List<Product>.from(products);
        emit(ProductsSuccess(products: _filteredProducts));
      },
    );
  }

  void searchProducts(String query) {
    print('searching.............. $query');
    final q = query.trim().toLowerCase();
    if (q.isEmpty) {
      _filteredProducts = List<Product>.from(_originalProducts);
    } else {
      _filteredProducts = _originalProducts.where((product) {
        final title = product.title ?? '';
        return title.toLowerCase().contains(q);
      }).toList();
    }
    print("Filtered products count: ${_filteredProducts.length}");
    emit(ProductsSuccess(products: _filteredProducts));
  }
}
