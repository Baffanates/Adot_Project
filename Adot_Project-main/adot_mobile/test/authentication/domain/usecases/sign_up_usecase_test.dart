import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:dartz/dartz.dart';
import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sign_up_usecase.dart';

import 'sign_up_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<AuthenticationRepository>()])
void main() {
  late SignUpUseCase useCase;
  late MockAuthenticationRepository mockAuthenticationRepository;

  setUp(() {
    mockAuthenticationRepository = MockAuthenticationRepository();
    useCase =
        SignUpUseCase(authenticationRepository: mockAuthenticationRepository);
  });

  final SignUpParams tSignUpParams = SignUpParams(
      firstName: '', lastName: '', email: '', password: '', phoneNumber: '');

  test('should sign up the user through the repository', () async {
    // Arrange
    when(mockAuthenticationRepository.signUp(
            signUpParams: anyNamed('signUpParams')))
        .thenAnswer((_) async => Right(
            null)); // Assuming successful signup returns void wrapped in a Right

    // Act
    final result = await useCase(tSignUpParams);

    // Assert
    expect(result, Right(null));
    verify(mockAuthenticationRepository.signUp(signUpParams: tSignUpParams));
    verifyNoMoreInteractions(mockAuthenticationRepository);
  });

  test('should return a failure when the signup fails', () async {
    // Arrange
    when(mockAuthenticationRepository.signUp(
            signUpParams: anyNamed('signUpParams')))
        .thenAnswer((_) async => Left(ServerFailure()));

    // Act
    final result = await useCase(tSignUpParams);

    // Assert
    expect(result, Left(ServerFailure()));
    verify(mockAuthenticationRepository.signUp(signUpParams: tSignUpParams));
    verifyNoMoreInteractions(mockAuthenticationRepository);
  });

  // Add more tests for other failure scenarios if necessary
}
