part of "user_bloc.dart";

abstract class UserEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchLocalUserInfoEvent extends UserEvent {}

class FetchRemoteUserInfoEvent extends UserEvent {
  final String userId;

  FetchRemoteUserInfoEvent(this.userId);

  @override
  List<Object?> get props => [userId];
}

class UpdateUserEvent extends UserEvent {
  final UserEntity user;

  UpdateUserEvent(this.user);

  @override
  List<Object?> get props => [user];
}
