import 'package:dartz/dartz.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/core/usecases/usecase.dart';
import 'package:flutter_practice/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';

class LoginUsecase implements Usecase<UserEntity, LoginParams> {
  final AuthRepository repository;

  LoginUsecase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(LoginParams params) async {
       return await repository.login(email: params.email, password: params.password);
  }

}

class LoginParams {
  final String email;
  final String password;

  LoginParams({required this.email, required this.password});
}
