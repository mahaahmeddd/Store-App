import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/core/utils/api_service.dart';
import 'package:storeapp/feauters/auth/data/models/user_model.dart';
import 'package:storeapp/feauters/auth/data/repos/auth_repo.dart';

class AuthRepoImpl implements AuthRepo {
  final ApiService _apiService;

  AuthRepoImpl(this._apiService);

  @override
  Future<Either<Faliuer, UserModel>> register(UserModel user) async {
    try {
      final response = await _apiService.post(
        endPoint: "users",
        data: user.toJson(),
      );

      return right(UserModel.fromJson(response));
    } on DioException catch (e) {
      return left(
        ServerFaliuer(
          e.response?.data["message"] ?? e.message ?? "Register failed",
        ),
      );
    } catch (e) {
      return left(ServerFaliuer("Unexpected error: $e"));
    }
  }

  @override
  Future<Either<Faliuer, UserModel>> login(UserModel user) async {
    try {
      final response = await _apiService.post(
        endPoint: "auth/login",
        data: {"username": user.username, "password": user.password},
      );

      // نفترض response هي Map<String,dynamic>
      final userModel = UserModel.fromJson(response); // id, username, email
      return right(userModel);
    } on DioException catch (e) {
      return left(
        ServerFaliuer(
          e.response?.data["message"] ?? e.message ?? "Login failed",
        ),
      );
    } catch (e) {
      return left(ServerFaliuer("Unexpected error: $e"));
    }
  }
}
