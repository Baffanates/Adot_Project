import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/entities/log_in_entity.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/log_in_usecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/log_in/log_in_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'login_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<LogInUseCase>()])
void main() {
  late MockLogInUseCase mockLogInUseCase;
  late LoginBloc loginBloc;

  setUp(() {
    mockLogInUseCase = MockLogInUseCase();
    loginBloc = LoginBloc(mockLogInUseCase);
  });

  group('LoginBloc', () {
    final testLoginParams = LoginParams(
      password: 'testPassword',
      phoneNumber: 'testPhoneNumber',
      email: 'testEmail',
      isByEmail: true,
    );

    test('initial state should be LoginFormInitial', () {
      expect(loginBloc.state, equals(LoginInitial()));
    });

    blocTest<LoginBloc, LoginFormState>(
      'emits [LoginLoading, LoginSuccess] when LogInUseCase succeeds',
      build: () {
        when(mockLogInUseCase(any))
            .thenAnswer((_) async => Right(LoginEntity(id: "", token: "")));
        return loginBloc;
      },
      act: (bloc) => bloc.add(LoginEvent(loginParams: testLoginParams)),
      expect: () => [LoginLoading(), LoginSuccess()],
    );

    blocTest<LoginBloc, LoginFormState>(
      'emits [LoginLoading, LoginFailed] when LogInUseCase fails',
      build: () {
        when(mockLogInUseCase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return loginBloc;
      },
      act: (bloc) => bloc.add(LoginEvent(loginParams: testLoginParams)),
      expect: () => [
        LoginLoading(),
        const LoginFailed(errorMessage: 'Failed'),
      ],
    );
  });
}
