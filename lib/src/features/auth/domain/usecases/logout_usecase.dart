import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';

class LogOutUsecase {
  AuthRepository authRepository;

  LogOutUsecase(this.authRepository);
  Future<Either<Exception, void>> execute() {
    return authRepository.logOutUser();
  }
}
