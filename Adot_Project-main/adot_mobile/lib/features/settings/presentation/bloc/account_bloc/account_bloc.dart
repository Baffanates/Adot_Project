import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/delete_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/log_out_account_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'account_event.dart';
part 'account_state.dart';

class AccountBloc extends Bloc<AccountEvent, AccountState> {
  LogoutAccountUseCase logoutAccountUseCase;
  DeleteAccountUseCase deleteAccountUseCase;
  AccountBloc(this.deleteAccountUseCase, this.logoutAccountUseCase)
      : super(AccountInitial()) {
    on<DeleteAccountEvent>(_onDeleteAccount);
    on<LogOutAccountEvent>(_onLogoutAccount);
  }

  void _onDeleteAccount(
      DeleteAccountEvent event, Emitter<AccountState> emit) async {
    emit(AccountDeleting());
    final result = await deleteAccountUseCase(NoParams());
    result.fold(
      (failure) => emit(AccountDeletionFailed()),
      (success) => emit(AccountDeleted()),
    );
  }

  void _onLogoutAccount(
      LogOutAccountEvent event, Emitter<AccountState> emit) async {
    emit(AccountLoggingOut());
    final result = await logoutAccountUseCase(NoParams());
    result.fold(
      (failure) => emit(AccountLoggingOutFailed()),
      (success) => emit(AccountLoggedOut()),
    );
  }
}
