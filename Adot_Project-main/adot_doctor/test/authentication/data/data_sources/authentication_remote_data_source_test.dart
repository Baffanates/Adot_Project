import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'authentication_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() async {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockClient client;

  // UserSimplePrefernce.init();
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  setUpAll(() async {
    client = MockClient();
  });
  const email = 'abc@gmail.com';

  group('Login', () {
    test('user has successfully logged in', () async {
      // arrange

      when(client.post(
        Uri.parse(loginUrl),
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async =>
          http.Response('{"data": {"tokens": {"accessToken": "token"}}}', 200));
      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);
      // act
      final response = dataSource.login(
        loginParams: LoginParams(
          email: email,
          password: 'password',
        ),
      );
      // assert
      expect(response, completion(isA<void>()));
    });

    test('user has failed to log in', () async {
      // arrange
      when(client.post(
        Uri.parse(loginUrl),
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response('{"message": "error"}', 400));
      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);
      // act
      final response = dataSource.login(
        loginParams: LoginParams(
          email: '+25111111111',
          password: 'password',
        ),
      );
      // assert
      expect(response, throwsA(isA<ServerException>()));
    });
  });
}
