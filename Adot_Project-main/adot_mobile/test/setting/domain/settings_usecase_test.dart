import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:adot_mobile/features/settings/data/repositories/setting_repository_impl.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/delete_account_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/get_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/log_out_account_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'settings_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SettingRepositoryImpl>()])
void main() {
  late MockSettingRepositoryImpl repository;
  late AddFeedbackUsecase feedbackUsecase;
  late ChangePasswordUseCase changePasswordUseCase;
  late DeleteAccountUseCase deleteAccountUseCase;
  late GetUserProfileUseCase getUserProfileUseCase;
  late LogoutAccountUseCase logoutAccountUseCase;
  ServerFailure failure = ServerFailure();
  setUp(() {
    repository = MockSettingRepositoryImpl();
    feedbackUsecase = AddFeedbackUsecase(repository);
    changePasswordUseCase =
        ChangePasswordUseCase(settingRepository: repository);
    deleteAccountUseCase = DeleteAccountUseCase(settingRepository: repository);
    getUserProfileUseCase = GetUserProfileUseCase(repository: repository);
    logoutAccountUseCase = LogoutAccountUseCase(settingRepository: repository);
  });

  group('AddFeedbackUsecase', () {
    test('should call repository to add feedback', () async {
      when(repository.addFeedback(any))
          .thenAnswer((realInvocation) async => Right(null));
      final result =
          await feedbackUsecase.call(FeedbackParam(feedback: '', rating: 4));
      expect(result.isRight(), true);
    });
    test('should call repository to add feedback throw exception', () async {
      when(repository.addFeedback(any))
          .thenAnswer((realInvocation) async => Left(failure));
      final result =
          await feedbackUsecase.call(FeedbackParam(feedback: '', rating: 4));
      expect(result.isLeft(), true);
    });
  });
  group('ChangePasswordUseCase', () {
    test('should call repository', () async {
      when(repository.changePasswrd(any))
          .thenAnswer((realInvocation) async => Right(null));
      final result = await changePasswordUseCase.call(
          ChangePasswordParams(oldPassword: 'oldPassword', newPassword: ''));
      expect(result.isRight(), true);
    });
    test('should  throw exception', () async {
      when(repository.changePasswrd(any))
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await changePasswordUseCase.call(
          ChangePasswordParams(oldPassword: 'oldPassword', newPassword: ''));
      expect(result.isLeft(), true);
    });
  });
  group('DeleteAccountUseCase', () {
    test('should call repository', () async {
      when(repository.deleteAccount())
          .thenAnswer((realInvocation) async => Right(null));
      final result = await deleteAccountUseCase.call(NoParams());
      expect(result.isRight(), true);
    });
    test('should  throw exception', () async {
      when(repository.deleteAccount())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await deleteAccountUseCase.call(NoParams());
      expect(result.isLeft(), true);
    });
  });
  group('GetUserProfileUseCase', () {
    test('should call repository', () async {
      when(repository.getUserProfile())
          .thenAnswer((realInvocation) async => Right(UserModel()));
      final result = await getUserProfileUseCase.call(NoParams());
      expect(result.isRight(), true);
    });
    test('should  throw exception', () async {
      when(repository.getUserProfile())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await getUserProfileUseCase.call(NoParams());
      expect(result.isLeft(), true);
    });
  });
  group('LogoutAccountUseCase', () {
    test('should call repository', () async {
      when(repository.logout())
          .thenAnswer((realInvocation) async => Right(null));
      final result = await logoutAccountUseCase.call(NoParams());
      expect(result.isRight(), true);
    });
    test('should  throw exception', () async {
      when(repository.logout())
          .thenAnswer((realInvocation) async => Left(failure));
      final result = await logoutAccountUseCase.call(NoParams());
      expect(result.isLeft(), true);
    });
  });
}
