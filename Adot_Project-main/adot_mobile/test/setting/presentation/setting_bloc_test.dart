import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/delete_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/get_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/log_out_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/account_bloc/account_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/change_password_bloc/change_password_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/feedback/feedback_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';

import 'setting_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AddFeedbackUsecase>(),
  MockSpec<ChangePasswordUseCase>(),
  MockSpec<DeleteAccountUseCase>(),
  MockSpec<LogoutAccountUseCase>(),
  MockSpec<GetUserProfileUseCase>(),
  MockSpec<UpdateUserProfileUseCase>()
])
void main() {
  late MockAddFeedbackUsecase mockAddFeedbackUsecase;
  late MockChangePasswordUseCase mockChangePasswordUseCase;
  late MockDeleteAccountUseCase mockDeleteAccountUseCase;
  late MockLogoutAccountUseCase mockLogoutAccountUseCase;
  late MockGetUserProfileUseCase mockGetUserProfileUseCase;
  late MockUpdateUserProfileUseCase mockUpdateUserProfileUseCase;

  late AccountBloc accountBloc;
  late ChangePasswordBloc changePasswordBloc;
  late FeedbackBloc feedbackBloc;
  late SettingBloc settingBloc;

  setUp(() {
    mockAddFeedbackUsecase = MockAddFeedbackUsecase();
    mockChangePasswordUseCase = MockChangePasswordUseCase();
    mockDeleteAccountUseCase = MockDeleteAccountUseCase();
    mockLogoutAccountUseCase = MockLogoutAccountUseCase();
    mockGetUserProfileUseCase = MockGetUserProfileUseCase();
    mockUpdateUserProfileUseCase = MockUpdateUserProfileUseCase();

    accountBloc =
        AccountBloc(mockDeleteAccountUseCase, mockLogoutAccountUseCase);
    changePasswordBloc = ChangePasswordBloc(mockChangePasswordUseCase);
    feedbackBloc = FeedbackBloc(mockAddFeedbackUsecase);
    settingBloc =
        SettingBloc(mockGetUserProfileUseCase, mockUpdateUserProfileUseCase);
  });
}
