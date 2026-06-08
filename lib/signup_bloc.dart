import 'signup_event.dart';
import 'signup_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupBloc extends Bloc<SignupEvent, SignupState> {
  SignupBloc() : super(SignupInitial()) {
    on<SignupButtonPressed>((event, emit) async {
      emit(SignupLoading());

      await Future.delayed(const Duration(seconds: 4));

      if (event.email.contains("@")) {
        emit(SignupSucces());
      } else {
        emit(SignupFailure("Invalid message..."));
      }
    });
  }
}
