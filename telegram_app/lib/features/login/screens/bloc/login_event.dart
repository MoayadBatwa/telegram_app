part of 'login_bloc.dart';

@immutable
sealed class LoginEvent {}

class LoginRequestEvent extends LoginEvent {
    final String phoneNumber;

  LoginRequestEvent({required this.phoneNumber});
}