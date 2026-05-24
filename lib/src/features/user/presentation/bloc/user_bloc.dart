import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:jenckee_vegetables_first_app/src/features/user/domain/usecases/update_user_info_usecase.dart';
import '../../../user/domain/usecases/fetch_local_user_info_usecase.dart';
import '../../../user/domain/usecases/fetch_remote_user_info_usecase.dart';
import '../../domain/entities/user_entity.dart';

part 'user_event.dart';
part 'user_state.dart';

class UserBloc extends Bloc<UserEvent, UserState> {
  final FetchLocalUserInfoUsecase fetchLocalUserInfoUsecase;
  final FetchRemoteUserInfoUsecase fetchRemoteUserInfoUsecase;
  final UpdateUserInfoUsecase updateUserInfoUsecase;

  UserBloc({
    required this.fetchLocalUserInfoUsecase,
    required this.fetchRemoteUserInfoUsecase,
    required this.updateUserInfoUsecase,
  }) : super(UserInitialState()) {
    on<FetchLocalUserInfoEvent>(
      (event, emit) async {
        emit(UserLoadingState());
        final result = await fetchLocalUserInfoUsecase.execute();
        result.fold(
          (exception) => emit(UserErrorState(exception.toString())),
          (user) => emit(UserLoadedState(user)),
        );
      },
    );

    on<FetchRemoteUserInfoEvent>(
      (event, emit) async {
        emit(UserLoadingState());
        final result = await fetchRemoteUserInfoUsecase.execute(event.userId);
        result.fold(
          (exception) => emit(UserErrorState(exception.toString())),
          (user) => emit(UserLoadedState(user)),
        );
      },
    );
    on<UpdateUserEvent>((event, emit) async {
      final result = await updateUserInfoUsecase.execute(event.user);
      final name = event.user.name.trim();
      final email = event.user.email.trim();
      final address = event.user.address.trim();
      final area = event.user.area.trim();

      if (name.isEmpty ||
          email.isEmpty ||
          address.isEmpty ||
          area.isEmpty ||
          event.user.phoneNumber.isNaN) {
        emit(UserDataValidationFailSatate());
        return;
      }

      emit(UserUpdateLoadingState());
      result.fold(
        (exception) {
          emit(UserUpdateErrorState(exception.toString()));
          print(exception);
        },
        (user) {
          emit(UserUpdateSuccessState());
          emit(UserLoadedState(user));
        },
      );
    });
  }
}
