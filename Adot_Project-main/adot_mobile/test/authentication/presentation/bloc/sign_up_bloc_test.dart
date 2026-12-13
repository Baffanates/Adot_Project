import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sign_up_usecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/sign_up/sign_up_bloc.dart';
import 'package:adot_mobile/features/settings/domain/entities/user_entity.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:bloc_test/bloc_test.dart';

import 'sign_up_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<SignUpUseCase>()])
void main() {
  late MockSignUpUseCase mockSignUpUseCase;
  late SignUpBloc signUpBloc;

  SignUpParams signUpParams = SignUpParams(
      firstName: 'firstName',
      lastName: 'lastName',
      email: 'email',
      password: 'password',
      phoneNumber: 'phoneNumber');

  setUp(() {
    mockSignUpUseCase = MockSignUpUseCase();
    signUpBloc = SignUpBloc(mockSignUpUseCase);
  });

  group('SignUpBloc', () {
    final tUser = UserEntity();

    test('initial state should be SignupInitial', () {
      expect(signUpBloc.state, equals(SignupInitial()));
    });

    blocTest(
      'emits [SignupLoading, SignupLoaded] when SignUpEvent is added and signup is successful',
      build: () {
        when(mockSignUpUseCase(any)).thenAnswer((_) async => Right(tUser));
        return signUpBloc;
      },
      act: (bloc) => bloc.add(SignUpEvent(signUpParams: signUpParams)),
      expect: () => [SignupLoading(), SignupLoaded()],
    );

    blocTest(
      'emits [SignupLoading, UserAlreadyRegistered] when SignUpEvent is added and user is already registered',
      build: () {
        when(mockSignUpUseCase(any)).thenAnswer((_) async => Left(
            UserAlreadyRegisteredFailure(errorMessage: 'User already exists')));
        return signUpBloc;
      },
      act: (bloc) => bloc.add(SignUpEvent(signUpParams: signUpParams)),
      expect: () => [
        SignupLoading(),
        UserAlreadyRegistered(errorMessage: 'User already exists')
      ],
    );

    blocTest(
      'emits [SignupLoading, SignupFailed] when SignUpEvent is added and signup fails',
      build: () {
        when(mockSignUpUseCase(any)).thenAnswer((_) async =>
            Left(ServerFailure(errorMessage: 'Failed to sign up')));
        return signUpBloc;
      },
      act: (bloc) => bloc.add(SignUpEvent(signUpParams: signUpParams)),
      expect: () =>
          [SignupLoading(), SignupFailed(errorMessage: 'Failed to sign up')],
    );
  });
}
