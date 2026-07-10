import 'package:dartz/dartz.dart';
import 'package:flutter_practice/core/error/exceptions.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/features/auth/data/datasources/auth_local_datasource.dart';
import 'package:flutter_practice/features/auth/data/datasources/auth_remote_datasource.dart';
import 'package:flutter_practice/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDatasource authRemoteDatasource;
  final AuthLocalDatasource authLocalDatasource;

  AuthRepositoryImpl({
    required this.authRemoteDatasource,
    required this.authLocalDatasource,
  });

  @override
  Future<Either<Failure, UserEntity>> getCurrentUser() async {
    try {
      final user = await authLocalDatasource.getCachedUser();

       if (user != null) {
        return Right(user);
      } else {
        return Left(CacheFailure());
      }
    } catch (e) {
     return  Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, bool>> isAuthenticated() async {
    try {
      final token = await authLocalDatasource.getCachedToken();
      return Right(token != null);
    } catch (e) {
      return Left(CacheFailure());
    }
  }

  @override
  Future<Either<Failure, UserEntity>> login({
    required String email,
    required String password,
  }) async {
    try {
      final user = await authRemoteDatasource.login(email, password);
      await authLocalDatasource.cacheToken('mock_token_${user.id}');
      return Right(user);
    } on InvalidCredentialsException {
      return Left(InvalidCredentialsFailure());
    } on ServerExceptions {
      return Left(ServerFailure());
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> logout() async {
    try {
      await authRemoteDatasource.logout();
      await authLocalDatasource.clearToken();
      return Right(null);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
