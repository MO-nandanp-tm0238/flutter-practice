import 'package:dartz/dartz.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/core/usecases/usecase.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';

class LogoutUsecase implements Usecase<void, NoParams> {
  final AuthRepository repository;

  LogoutUsecase({required this.repository});

  @override
  Future<Either<Failure, void>> call(NoParams params) async {
    return await repository.logout();
  }
}
