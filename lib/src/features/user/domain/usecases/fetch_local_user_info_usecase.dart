import 'package:dartz/dartz.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/repositories/user_repository.dart';
import '../entities/user_entity.dart';

class FetchLocalUserInfoUsecase {
  UserRepository userRepository;

  FetchLocalUserInfoUsecase(this.userRepository);
  Future<Either<Exception, UserEntity>> execute() {
    return userRepository.fetchLocalUserInfo();
  }
}
