import 'package:dartz/dartz.dart';
import '../repositories/auth_repository.dart';

class RegistrationUsecase {
  AuthRepository authRepository;

  RegistrationUsecase(this.authRepository);
  Future<Either<Exception, void>> execute({
    required String email,
    required String password,
    required String name,
    required int phoneNumber,
    required String address,
    required String area,
    required int pincode,
  }) {
    return authRepository.registerUser(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        address: address,
        area: area,
        pinecode: pincode);
  }
}
