import 'package:dartz/dartz.dart';

import '../entities/user_entity.dart';

abstract class UserRepository {
  Future<Either<Exception, UserEntity>> fetchLocalUserInfo();
  Future<Either<Exception, UserEntity>> fetchRemoteUserInfo(String userId);
  Future<Either<Exception, UserEntity>> updateUserInfo(UserEntity user);
}
