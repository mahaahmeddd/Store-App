import 'package:get_it/get_it.dart';
import 'package:storeapp/core/utils/api_service.dart';
import 'package:storeapp/feauters/auth/data/repos/auth_repo_impl.dart';
import 'package:storeapp/feauters/cart/data/repos/cart_repo_impl.dart';
import 'package:storeapp/feauters/home/data/repos/home_repo_impl.dart';

final getIt = GetIt.instance;

void setUp() {
  getIt.registerSingleton<ApiService>(ApiService());

  getIt.registerSingleton<HomeRepoImpl>(HomeRepoImpl(getIt.get<ApiService>()));
  getIt.registerSingleton<CartRepoImpl>(CartRepoImpl(getIt.get<ApiService>()));
  getIt.registerSingleton<AuthRepoImpl>(AuthRepoImpl(getIt.get<ApiService>()));
}
