import 'package:dartz/dartz.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/core/usecases/usecase.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';

class CheckAuthUsecase implements Usecase<bool, NoParams> {
  final AuthRepository repository;

  CheckAuthUsecase({required this.repository});

  @override
  Future<Either<Failure, bool>> call(NoParams params) async {
    return await repository.isAuthenticated();
  }
}
