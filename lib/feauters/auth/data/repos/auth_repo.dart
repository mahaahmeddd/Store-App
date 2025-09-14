import 'package:dartz/dartz.dart';
import 'package:storeapp/core/error/faliuer.dart';
import 'package:storeapp/feauters/auth/data/models/user_model.dart';

abstract class AuthRepo {
  Future<Either<Faliuer, UserModel>> register(UserModel user);
  Future<Either<Faliuer, UserModel>> login(UserModel user);
}
