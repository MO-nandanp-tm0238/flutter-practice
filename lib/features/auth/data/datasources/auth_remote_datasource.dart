import 'package:flutter_practice/core/error/exceptions.dart';
import 'package:flutter_practice/features/auth/data/models/user_model.dart';

abstract class AuthRemoteDatasource {
  Future<UserModel> login(String email, String password);
  Future<void> logout();
}

class AuthRemoteDatasourceImpl implements AuthRemoteDatasource {
  @override
  Future<UserModel> login(String email, String password) async {
    await Future.delayed(Duration(seconds: 1));

    if (email == "test@gmail.com" && password == "123456789") {
      return UserModel(id: "1", name: "Test User", email: "test@gmail.com");
    } else {
      throw InvalidCredentialsException();
    }
  }

  @override
  Future<void> logout() async {
    await Future.delayed(Duration(milliseconds: 500));
  }
}
