import 'package:dartz/dartz.dart';
import '../repositories/user_repository.dart';
import '../entities/user_entity.dart';

class UpdateUserInfoUsecase {
  final UserRepository userRepository;

  UpdateUserInfoUsecase(this.userRepository);

  Future<Either<Exception, UserEntity>> execute(UserEntity user) {
    return userRepository.updateUserInfo(user);
  }
}
