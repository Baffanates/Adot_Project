import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_local_data_source.dart';
import 'package:adot_mobile/features/settings/data/data_sources/setting_remote_data_source.dart';
import 'package:adot_mobile/features/settings/data/models/user_model.dart';
import 'package:adot_mobile/features/settings/data/repositories/setting_repository_impl.dart';
import 'package:adot_mobile/features/settings/domain/usecases/add_feedback_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/change_password_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'settings_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<SettingRemoteDataSource>(),
  MockSpec<SettingLocalDataSource>(),
  MockSpec<NetworkInfo>()
])
void main() {
  late MockSettingRemoteDataSource mockSettingRemoteDataSource;
  late MockSettingLocalDataSource mockSettingLocalDataSource;
  late MockNetworkInfo mockNetworkInfo;
  late SettingRepositoryImpl settingsRepository;
  // ServerFailure failure = ServerFailure();

  setUp(() {
    mockSettingRemoteDataSource = MockSettingRemoteDataSource();
    mockSettingLocalDataSource = MockSettingLocalDataSource();
    mockNetworkInfo = MockNetworkInfo();
    settingsRepository = SettingRepositoryImpl(
        settingRemoteDataSource: mockSettingRemoteDataSource,
        settingLocalDataSource: mockSettingLocalDataSource,
        networkInfo: mockNetworkInfo);
  });

  group('get user profile', () {
    test('should return success remote', () async {
      when(mockNetworkInfo.isConnected)
          .thenAnswer((realInvocation) async => true);
      when(mockSettingRemoteDataSource.getUserProfile())
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.getUserProfile();
      expect(result.isRight(), true);
    });
    test('should return success local', () async {
      when(mockNetworkInfo.isConnected)
          .thenAnswer((realInvocation) async => false);
      when(mockSettingLocalDataSource.getUserProfile())
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.getUserProfile();
      expect(result.isRight(), true);
    });
    test('should return failure', () async {
      when(mockNetworkInfo.isConnected)
          .thenAnswer((realInvocation) async => true);
      when(mockSettingRemoteDataSource.getUserProfile())
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository.getUserProfile();
      expect(result.isLeft(), true);
    });
  });

  group('update profile', () {
    test('should return success remote', () async {
      when(mockNetworkInfo.isConnected)
          .thenAnswer((realInvocation) async => true);
      when(mockSettingRemoteDataSource.updateUserProfile(any))
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.updateUserProfile(UserParams());
      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(mockNetworkInfo.isConnected)
          .thenAnswer((realInvocation) async => false);
      when(mockSettingRemoteDataSource.updateUserProfile(any))
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository.updateUserProfile(UserParams());

      expect(result.isLeft(), true);
    });
  });
  group('change password repository', () {
    test('should return success', () async {
      when(mockSettingRemoteDataSource.changePassword(any))
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.changePasswrd(
          ChangePasswordParams(oldPassword: '', newPassword: ''));

      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(mockSettingRemoteDataSource.changePassword(any))
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository.changePasswrd(
          ChangePasswordParams(oldPassword: '', newPassword: ''));

      expect(result.isLeft(), true);
    });
  });

  group('delete  account repository', () {
    test('should return success', () async {
      when(mockSettingRemoteDataSource.deleteAccount())
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.deleteAccount();

      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(mockSettingRemoteDataSource.deleteAccount())
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository.deleteAccount();

      expect(result.isLeft(), true);
    });
  });

  group('logout  account repository', () {
    test('should return success', () async {
      when(mockSettingRemoteDataSource.logout())
          .thenAnswer((realInvocation) async => UserModel());
      final result = await settingsRepository.logout();

      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(mockSettingRemoteDataSource.logout())
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository.logout();

      expect(result.isLeft(), true);
    });
  });

  group('addfeedback repository', () {
    test('should return success', () async {
      when(mockSettingRemoteDataSource.addFeedback(any))
          .thenAnswer((realInvocation) async => null);
      final result = await settingsRepository
          .addFeedback(FeedbackParam(feedback: '', rating: 4));

      expect(result.isRight(), true);
    });

    test('should return failure', () async {
      when(mockSettingRemoteDataSource.addFeedback(any))
          .thenAnswer((realInvocation) async => throw (Exception));
      final result = await settingsRepository
          .addFeedback(FeedbackParam(feedback: '', rating: 4));

      expect(result.isLeft(), true);
    });
  });
}
