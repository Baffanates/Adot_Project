import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/reset_password.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/sendOtpUsecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/forget_password/forget_password_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'forget_password_bloc_test.mocks.dart';
@GenerateNiceMocks([
  MockSpec<SendOtpUsecase>(),
  MockSpec<ResetPasswordUsecase>(),
])
void main() {
  late MockSendOtpUsecase mockSendOtpUsecase;
  late MockResetPasswordUsecase mockResetPasswordUsecase;
  late ForgetPasswordBloc forgetPasswordBloc;

  setUp(() {
    mockSendOtpUsecase = MockSendOtpUsecase();
    mockResetPasswordUsecase = MockResetPasswordUsecase();
    forgetPasswordBloc =
        ForgetPasswordBloc(mockResetPasswordUsecase, mockSendOtpUsecase);
  });

  group('ForgetPasswordBloc', () {
    blocTest<ForgetPasswordBloc, ForgetPasswordState>(
      'emits [SendOtpLoadingState, SendOtpSuccessState] when SendOtpUsecase succeeds',
      build: () {
        when(mockSendOtpUsecase(any)).thenAnswer((_) async => Right(null));
        return forgetPasswordBloc;
      },
      act: (bloc) => bloc.add(SendOtpButtonEvent(
          phoneNumber: '1234567890', email: '', isByEmail: false)),
      expect: () => [SendOtpLoadingState(), SendOtpSuccessState()],
    );

    blocTest<ForgetPasswordBloc, ForgetPasswordState>(
      'emits [SendOtpLoadingState, SendOtpFailState] when SendOtpUsecase fails',
      build: () {
        when(mockSendOtpUsecase(any)).thenAnswer((_) async => Left(ServerFailure(
            errorMessage:
                'Send OTP Failed'))); // Replace yourFailureType with your actual failure type
        return forgetPasswordBloc;
      },
      act: (bloc) => bloc.add(SendOtpButtonEvent(
          phoneNumber: 'wrong_number', email: '', isByEmail: false)),
      expect: () => [
        SendOtpLoadingState(),
        SendOtpFailState(errorMessage: 'Send OTP Failed')
      ],
    );

    blocTest<ForgetPasswordBloc, ForgetPasswordState>(
      'emits [ContinueToLoginLoadingState, ContinueToLoginSuccesssState] when ResetPasswordUsecase succeeds',
      build: () {
        when(mockResetPasswordUsecase(any)).thenAnswer((_) async => Right(
            null)); // Replace yourSuccessType with your actual success type
        return forgetPasswordBloc;
      },
      act: (bloc) => bloc.add(ContinueToLoginPageEvent(
          password: 'new_password',
          phoneNumber: '1234567890',
          email: '',
          isByEmail: false)),
      expect: () =>
          [ContinueToLoginLoadingState(), ContinueToLoginSuccesssState()],
    );

    blocTest<ForgetPasswordBloc, ForgetPasswordState>(
      'emits [ContinueToLoginLoadingState, ContinueToLoginFailState] when ResetPasswordUsecase fails',
      build: () {
        when(mockResetPasswordUsecase(any)).thenAnswer((_) async => Left(
            ServerFailure(
                errorMessage:
                    'Reset Password Failed'))); // Replace yourFailureType with your actual failure type
        return forgetPasswordBloc;
      },
      act: (bloc) => bloc.add(ContinueToLoginPageEvent(
          password: 'wrong_password',
          phoneNumber: '1234567890',
          email: '',
          isByEmail: false)),
      expect: () => [
        ContinueToLoginLoadingState(),
        ContinueToLoginFailState(errorMessage: 'Reset Password Failed')
      ],
    );
  });
}
