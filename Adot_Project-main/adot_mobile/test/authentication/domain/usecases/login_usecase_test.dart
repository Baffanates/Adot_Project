import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';

import 'resend_otp_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late LogInUseCase useCase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    useCase =
        LogInUseCase(authenticationRepository: mockAuthenticationRepository);
  });

  final tPassword = 'testPassword';
  final tPhoneNumber = 'testPhoneNumber';
  const email = 'abc@gmail.com';
  const isByEmail = false;
  final tLoginParams = LoginParams(
    password: tPassword,
    phoneNumber: tPhoneNumber,
    isByEmail: isByEmail,
    email: email,
  );
  final tLoginEntity = LoginEntity(id: '', token: '');

  test('should get LoginEntity from the repository', () async {
    // Arrange
    when(mockAuthenticationRepository.login(loginParams: tLoginParams))
        .thenAnswer((_) async => Right(tLoginEntity));

    // Act
    final result = await useCase(tLoginParams);

    // Assert
    expect(result, Right(tLoginEntity));
    verify(mockAuthenticationRepository.login(loginParams: tLoginParams));
    verifyNoMoreInteractions(mockAuthenticationRepository);
  });

  // Add more tests to cover various scenarios like handling failures, etc.
}
