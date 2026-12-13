import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/authentication/data/data_sources/authentication_remote_data_source.dart';
import 'package:adot_mobile/features/authentication/data/models/addtional_vitals_model.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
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
    // await Firebase.initializeApp(
    //   name: 'adot_test',
    //   options: DefaultFirebaseOptions.currentPlatform,
    // );
    // await FirebaseMessaging.instance.getInitialMessage();
    // FirebaseMessagingConfig().initialState();
  });
  const email = 'abc@gmail.com';
  const isByEmail = false;

  group('Sign up', () {
    test('user has successfully signed up', () async {
      when(client.post(
        Uri.parse(signUpUrl),
        headers: anyNamed('headers'),
        body: anyNamed('body'),
      )).thenAnswer((_) async => http.Response('{"user": {"_id": "id"}}', 200));
      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);
      // act
      final response = dataSource.signUp(
        signUpParams: SignUpParams(
            firstName: 'firstName',
            lastName: 'lastName',
            password: 'password',
            phoneNumber: '+25111111111'),
      );
      // assert
      expect(response, completion(isA<void>()));
    });
  });

  // group('Login', () {
  //   test('user has successfully logged in', () async {
  //     // arrange

  //

  //     when(client.post(
  //       Uri.parse(loginUrl),
  //       headers: anyNamed('headers'),
  //       body: anyNamed('body'),
  //     )).thenAnswer((_) async =>
  //         http.Response('{"data": {"id": "id", "token": "token",}}', 200));
  //     final dataSource = AuthenticationRemoteDataSourceImpl(client: client);
  //     // act
  //     final response = dataSource.login(
  //       loginParams: LoginParams(
  //         phoneNumber: '+25111111111',
  //         password: 'password',
  //       ),
  //     );
  //     // assert
  //     expect(response, completion(isA<LoginModel>()));
  //   });
  // });

  group('Additional vitals', () {
    test('user has successfully added additional vitals', () async {
      final additionalVitalsParams = AdditionalVitalsParams(
        lastMentrualCycle: DateTime(2024, 1, 1),
        bloodType: 'AB+',
        dueDate: DateTime(2024, 12, 31),
        isDiabetic: false,
        isHypotensive: true,
        isHypertensive: false,
        birthDate: DateTime(1990, 1, 1),
        numberOfChildren: 2,
        firstUltraSoundDate: DateTime(2024, 2, 1),
        selectedWeek: 20,
      );

      when(client.put(
        Uri.parse(
          additionalVitalsUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('{"data": {}}', 200));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.sendAdditionalVitals(
        additionalVitalsParams: additionalVitalsParams,
      );

      // assert
      expect(response, completion(isA<AdditionalVitalsModel>()));
    });

    // Failing test case
    test('user has failed to add additional vitals', () async {
      final additionalVitalsParams = AdditionalVitalsParams(
        lastMentrualCycle: DateTime(2024, 1, 1),
        bloodType: 'AB+',
        dueDate: DateTime(2024, 12, 31),
        isDiabetic: false,
        isHypotensive: true,
        isHypertensive: false,
        birthDate: DateTime(1990, 1, 1),
        numberOfChildren: 2,
        firstUltraSoundDate: DateTime(2024, 2, 1),
        selectedWeek: 20,
      );

      when(client.put(
        Uri.parse(
          additionalVitalsUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('{"data": {}}', 400));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.sendAdditionalVitals(
        additionalVitalsParams: additionalVitalsParams,
      );

      // assert
      expect(response, throwsException);
    });
  });

  group('Resend OTP', () {
    test('resend OTP', () async {
      const phoneNumber = '+25111111111';

      when(client.post(
        Uri.parse(
          resendOtpUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('{"data": {}}', 200));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.resendOtp(
        phoneNumber: phoneNumber,
        isByEmail: isByEmail,
        email: email,
      );

      // assert
      expect(response, completion(isA<void>()));
    });
  });

  group('Reset password', () {
    test('reset password', () async {
      const phoneNumber = '0911111111';
      const password = 'password';

      when(client.post(
        Uri.parse(
          resetPasswordUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('{"data": {}}', 200));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.resetPassword(
        phoneNumber: phoneNumber,
        password: password,
        isByEmail: isByEmail,
        email: email,
      );

      // assert
      expect(response, completion(isA<void>()));
    });
  });

  group('Verify OTP', () {
    test('verify OTP', () async {
      const phoneNumber = '+25111111111';
      const otp = '1234';
      const prevPage = RouteNames.signupRoute;

      when(client.post(
        Uri.parse(
          verifyOtpUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response(
          '{"data": {"user": {"_id": ""}, "token": {"accessToken": ""} }}',
          200));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.verifyOtp(
        phoneNumber: phoneNumber,
        otp: otp,
        prevPage: prevPage,
        email: email,
        isByEmail: isByEmail,
      );

      // assert
      expect(response, completion(isA<void>()));
    });

    test('reset OTP', () async {
      const phoneNumber = '+25111111111';
      const otp = '1234';
      const prevPage = '';

      when(client.post(
        Uri.parse(
          resetOtpVerifyUrl,
        ),
        body: anyNamed('body'),
        headers: anyNamed('headers'),
      )).thenAnswer((_) async => http.Response('{"data": {}}', 200));

      final dataSource = AuthenticationRemoteDataSourceImpl(client: client);

      // act
      final response = dataSource.verifyOtp(
        phoneNumber: phoneNumber,
        otp: otp,
        prevPage: prevPage,
        email: email,
        isByEmail: isByEmail,
      );

      // assert
      expect(response, completion(isA<void>()));
    });
  });
}
