import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../user/domain/usecases/fetch_local_user_info_usecase.dart';
import '../../domain/usecases/forgot_password_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import '../../domain/usecases/registration_usecase.dart';

part 'auth_event.dart';
part 'auth_state.dart';

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  RegistrationUsecase registrationUsecase;
  LoginUsecase loginUsecase;
  LogOutUsecase logOutUsecase;
  FetchLocalUserInfoUsecase fetchUserInfoUsecase;
  ForgotPasswordUsecase forgetPasswordUsecase;

  AuthBloc({
    required this.registrationUsecase,
    required this.loginUsecase,
    required this.logOutUsecase,
    required this.fetchUserInfoUsecase,
    required this.forgetPasswordUsecase,
  }) : super(AuthInitial()) {
    on<RegisterationEvent>(
        (RegisterationEvent event, Emitter<AuthState> emit) async {
      final name = event.name.trim();
      final email = event.email.trim();
      final password = event.password.trim();
      final confirmPassword = event.confirmPassword.trim();
      final phoneNumber = int.tryParse(event.phoneNumber.trim());
      final address = event.address.trim();
      final area = event.area.trim();
      final pinecode = int.tryParse(event.pincode.trim());

      if (name.isEmpty ||
          email.isEmpty ||
          password.isEmpty ||
          confirmPassword.isEmpty ||
          (phoneNumber == null) ||
          (pinecode == null)) {
        emit(RegisterationFailureState());
        return;
      }

      if (confirmPassword != password) {
        emit(ConfirmPasswordAndPasswordNotMatch());
        return;
      }

      emit(LoadingState());
      Either result = await registrationUsecase.execute(
        email: email,
        password: password,
        name: name,
        phoneNumber: phoneNumber,
        address: address,
        area: area,
        pincode: pinecode,
      );

      result.fold(
        (left) {
          emit(RegisterationFailureState());
        },
        (right) {
          emit(RegisterationSuccessState());
        },
      );
    });

    on<LogInEvent>((LogInEvent event, Emitter<AuthState> emit) async {
      emit(LoadingState());
      final email = event.email.trim();
      final password = event.password.trim();

      if (email.isEmpty || password.isEmpty) {
        emit(LoginFailureState());
        return;
      }

      Either result = await loginUsecase.execute(
        email: email,
        password: password,
      );

      result.fold(
        (left) {
          emit(LoginFailureState());
        },
        (right) => emit(LoginSuccessState()),
      );
    });

    on<LogOutEvent>((LogOutEvent event, Emitter<AuthState> emit) async {
      emit(LoadingState());
      Either result = await logOutUsecase.execute();
      result.fold(
        (left) => emit(LogOutFailureState()),
        (right) => emit(LogOutSuccessState()),
      );
    });

    on<ForgotPasswordEvent>((event, emit) async {
      emit(LoadingState());
      final email = event.email.trim();

      if (email.isEmpty) {
        emit(ForgotPasswordFailureState(errorMessage: 'Email is required.'));
        return;
      }

      final result = await forgetPasswordUsecase.execute(email: email);
      result.fold(
        (l) => emit(ForgotPasswordFailureState(errorMessage: l.toString())),
        (r) => emit(ForgotPasswordSuccessState()),
      );
    });
  }
}
