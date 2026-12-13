import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/features/authentication/domain/entities/login_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_doctor/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';

import 'login_usecase_test.mocks.dart';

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
  const email = 'abc@gmail.com';
  final tLoginParams = LoginParams(
    password: tPassword,
    email: email,
  );

  test('should return null from the repository', () async {
    // Arrange
    when(mockAuthenticationRepository.login(loginParams: tLoginParams))
        .thenAnswer((_) async => Right(LoginEntity(isVerified: true, profileComplete: true, token: '')));

    // Act
    final result = await useCase(tLoginParams);

    // Assert
    expect(result, Right(null));
    verify(mockAuthenticationRepository.login(loginParams: tLoginParams));
    verifyNoMoreInteractions(mockAuthenticationRepository);
  });

  test('should return an error from the repository', () async {
    // Arrange
    when(mockAuthenticationRepository.login(loginParams: tLoginParams))
        .thenAnswer((_) async => Left(ServerFailure()));

    // Act
    final result = await useCase(tLoginParams);

    // Assert
    expect(result, Left(ServerFailure()));
    verify(mockAuthenticationRepository.login(loginParams: tLoginParams));
    verifyNoMoreInteractions(mockAuthenticationRepository);
  });

}
