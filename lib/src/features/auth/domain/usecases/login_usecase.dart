import 'package:dartz/dartz.dart';

import '../repositories/auth_repository.dart';

class LoginUsecase {
  AuthRepository authRepository;

  LoginUsecase(this.authRepository);
  Future<Either<Exception, void>> execute({
    required String email,
    required String password,
  }) {
    return authRepository.loginUser(email: email, password: password);
  }
}
