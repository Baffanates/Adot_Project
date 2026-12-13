import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sign_up_usecase.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

part 'sign_up_event.dart';
part 'sign_up_state.dart';

class SignUpBloc extends Bloc<SignUpFormEvent, SignUpFormState> {
  SignUpUseCase signUpUseCase;

  SignUpBloc(this.signUpUseCase) : super(SignupInitial()) {
    on<SignUpEvent>(_onSignup);
  }

  void _onSignup(SignUpEvent event, Emitter<SignUpFormState> emit) async {
    emit(SignupLoading());

    final response = await signUpUseCase(
      SignUpParams(
        firstName: event.signUpParams.firstName,
        lastName: event.signUpParams.lastName,
        password: event.signUpParams.password,
        phoneNumber: event.signUpParams.phoneNumber,
        email: event.signUpParams.email,
      ),
    );

    response.fold((l) {
      if (l is UserAlreadyRegisteredFailure) {
        emit(UserAlreadyRegistered(errorMessage: l.errorMessage));
      } else {
        emit(SignupFailed(errorMessage: l.errorMessage));
      }
    }, (r) => emit(SignupLoaded()));
  }
}
