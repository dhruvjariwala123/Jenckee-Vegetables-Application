import 'package:dartz/dartz.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/repositories/user_repository.dart';
import '../entities/user_entity.dart';

class FetchRemoteUserInfoUsecase {
  UserRepository userRepository;

  FetchRemoteUserInfoUsecase(this.userRepository);
  Future<Either<Exception, UserEntity>> execute(String userId) {
    return userRepository.fetchRemoteUserInfo(userId);
  }
}
