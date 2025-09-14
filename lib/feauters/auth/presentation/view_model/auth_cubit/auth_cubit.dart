import 'package:bloc/bloc.dart';
import 'package:storeapp/feauters/auth/data/models/user_model.dart';
import 'package:storeapp/feauters/auth/data/repos/auth_repo.dart';

import 'package:storeapp/feauters/auth/presentation/view_model/auth_cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._authRepo) : super(AuthInitial());
  AuthRepo _authRepo;

  Future<void> register(UserModel user) async {
    emit(AuthLoading());
    final result = await _authRepo.register(user);
    result.fold(
      (failuer) => emit(AuthFailure(failuer.errorMessage)),
      (success) => emit(AuthSuccess(user: user)),
    );
  }

  Future<void> login(UserModel user) async {
    emit(AuthLoading());
    final result = await _authRepo.login(user);
    result.fold(
      (failuer) => emit(AuthFailure(failuer.errorMessage)),
      (success) => emit(AuthSuccess(user: success)),
    );
  }
}
