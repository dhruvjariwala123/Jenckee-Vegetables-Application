import 'package:dartz/dartz.dart';
import 'package:jenckee_vegetables_first_app/src/core/exceptions/app_exceptions.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_local_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/data_source/user_remote_data_source.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/data/model/user_model.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final UserLocalDataSource localDataSource;
  final UserRemoteDataSource remoteDataSource;

  UserRepositoryImpl(
      {required this.localDataSource, required this.remoteDataSource});

  @override
  Future<Either<Exception, UserEntity>> fetchLocalUserInfo() async {
    final result = await localDataSource.fetchUserInfo();
    return result.fold((left) => Left(left), (right) {
      return Right(UserEntity.fromUserModel(right));
    });
  }

  @override
  Future<Either<Exception, UserEntity>> fetchRemoteUserInfo(
      String userId) async {
    final result = await remoteDataSource.fetchUserInfo(userId);
    return result.fold((left) => Left(left), (right) {
      return Right(UserEntity.fromUserModel(right));
    });
  }

  @override
  Future<Either<Exception, UserEntity>> updateUserInfo(UserEntity user) async {
    final remoteResult =
        await remoteDataSource.updateUserData(UserModel.fromEntity(user));
    final isSuccess = remoteResult.fold((left) => false, (right) => true);
    if (isSuccess) {
      final localResult =
          await localDataSource.updateUserInfo(UserModel.fromEntity(user));
      final localSucess = localResult.fold((left) => false, (right) => true);
      if (localSucess) {
        return Right(user);
      } else {
        return Left(UpdateUserException(
            "Error in updating User data on Local data source"));
      }
    } else {
      return Left(UpdateUserException(
          "Error in updating User data on remote data source"));
    }
  }
}
