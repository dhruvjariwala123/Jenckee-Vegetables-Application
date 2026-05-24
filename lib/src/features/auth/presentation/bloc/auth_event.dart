part of 'auth_bloc.dart';

sealed class AuthEvent extends Equatable {
  const AuthEvent();

  @override
  List<Object> get props;
}

class RegisterationEvent extends AuthEvent {
  final String name;
  final String email;
  final String password;
  final String confirmPassword;
  final String phoneNumber;
  final String address;
  final String area;
  final String pincode;

  const RegisterationEvent({
    required this.name,
    required this.email,
    required this.password,
    required this.confirmPassword,
    required this.phoneNumber,
    required this.address,
    required this.area,
    required this.pincode,
  });

  @override
  // TODO: implement props
  List<Object> get props => [
        name,
        email,
        password,
        confirmPassword,
        phoneNumber,
        address,
        area,
        pincode
      ];
}

class LogInEvent extends AuthEvent {
  final String email;
  final String password;
  const LogInEvent({required this.email, required this.password});

  @override
  List<Object> get props => [email, password];
}

class LogOutEvent extends AuthEvent {
  @override
  List<Object> get props => [];
}

class ForgotPasswordEvent extends AuthEvent {
  String email;
  ForgotPasswordEvent({required this.email});
  @override
  List<Object> get props => [];
}
