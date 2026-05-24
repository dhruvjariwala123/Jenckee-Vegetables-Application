import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';

class ForgotPasswordUsecase {
  AuthRepository authRepository;

  ForgotPasswordUsecase(this.authRepository);
  Future<Either<Exception, void>> execute({required String email}) {
    return authRepository.forgotPassword(email: email);
  }
}
