import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:telegram_app/core/auth_repo/auth_repo.dart';

part 'login_event.dart';
part 'login_state.dart';

class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(LoginInitial()) {
    on<LoginRequestEvent>(loginMethod);
  }

  FutureOr<void> loginMethod(
    LoginRequestEvent event,
    Emitter<LoginState> emit,
  ) async {
    emit(LoadingState());

    if (await AuthRepo.login(phoneNumber: event.phoneNumber)) {
      emit(SuccessState());
    } else {
      emit(ErrorState(message: "Phone Number is not correct"));
    }
  }
}
