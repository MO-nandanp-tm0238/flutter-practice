import 'package:dartz/dartz.dart';
import 'package:flutter_practice/core/error/failures.dart';
import 'package:flutter_practice/core/usecases/usecase.dart';
import 'package:flutter_practice/features/auth/domain/entities/user_entity.dart';
import 'package:flutter_practice/features/auth/domain/repositories/auth_repository.dart';

class GetCurrentuserUsecase implements Usecase<UserEntity, NoParams> {
  final AuthRepository repository;

  GetCurrentuserUsecase({required this.repository});

  @override
  Future<Either<Failure, UserEntity>> call(NoParams params) async {
    return await repository.getCurrentUser();
  }
}
