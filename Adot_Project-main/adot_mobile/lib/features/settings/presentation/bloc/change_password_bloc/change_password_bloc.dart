import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';


part 'change_password_event.dart';
part 'change_password_state.dart';

class ChangePasswordBloc
    extends Bloc<ChangePasswordEvent, ChangePasswordState> {
  ChangePasswordUseCase changePasswordUseCase;
  ChangePasswordBloc(this.changePasswordUseCase)
      : super(ChangePasswordInitial()) {
    on<ChangePassword>(_onChangePassword);
  }

  void _onChangePassword(
      ChangePassword event, Emitter<ChangePasswordState> emit) async {
    final response = await changePasswordUseCase(event.params);

    response.fold(
        (l) => emit(ChangePasswordLoadingFailed()), (r) => emit(ChangePasswordLoaded()));
  }
}
