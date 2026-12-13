import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/resendOtp.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/verify_otp.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/verify_otp/verify_otp_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'verify_otp_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<ResendOtpUsecase>(),
  MockSpec<VerifyOtpUsecase>(),
])
void main() {
  late MockResendOtpUsecase mockResendOtpUsecase;
  late MockVerifyOtpUsecase mockVerifyOtpUsecase;
  late VerifyOtpBloc verifyOtpBloc;

  setUp(() {
    mockResendOtpUsecase = MockResendOtpUsecase();
    mockVerifyOtpUsecase = MockVerifyOtpUsecase();
    verifyOtpBloc = VerifyOtpBloc(mockResendOtpUsecase, mockVerifyOtpUsecase);
  });

  group('VerifyOtpBloc', () {
    blocTest<VerifyOtpBloc, VerifyOtpState>(
      'emits [VerifyOtpLoadingState, VerifyOtpLoadedState] when VerifyOtpUsecase succeeds',
      build: () {
        // Mock the successful verification case
        when(mockVerifyOtpUsecase(any)).thenAnswer((_) async => Right(null));
        return verifyOtpBloc;
      },
      act: (bloc) => bloc.add(VerifyOtpButtonEvent(
          prevPage: '',
          otp: '123456',
          phoneNumber: '1234567890',
          email: '',
          isByEmail: false)),
      expect: () => [VerifyOtpLoadingState(), VerifyOtpLoadedState()],
    );

    blocTest<VerifyOtpBloc, VerifyOtpState>(
      'emits [VerifyOtpErrorState] when VerifyOtpUsecase fails',
      build: () {
        // Mock the failing verification case
        when(mockVerifyOtpUsecase(any))
            .thenAnswer((_) async => Left(ServerFailure()));
        return verifyOtpBloc;
      },
      act: (bloc) => bloc.add(VerifyOtpButtonEvent(
          prevPage: '',
          otp: 'wrong_otp',
          phoneNumber: '1234567890',
          email: '',
          isByEmail: false)),
      expect: () => [
        VerifyOtpLoadingState(),
        VerifyOtpErrorState(errorMessage: 'Server failure')
      ],
    );

    blocTest<VerifyOtpBloc, VerifyOtpState>(
      'emits [ResendOtpSuccessState] when ResendOtpUsecase succeeds',
      build: () {
        // Mock the successful resend case
        when(mockResendOtpUsecase(any)).thenAnswer((_) async => Right(null));
        return verifyOtpBloc;
      },
      act: (bloc) => bloc.add(ResendOtpButtonEvent(
          phoneNumber: '1234567890', email: '', isByEmail: false)),
      expect: () => [ResendOtpSuccessState()],
    );

    blocTest<VerifyOtpBloc, VerifyOtpState>(
      'emits [VerifyOtpErrorState] when ResendOtpUsecase fails',
      build: () {
        // Mock the failing resend case
        when(mockResendOtpUsecase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: 'Resend Failed')));
        return verifyOtpBloc;
      },
      act: (bloc) => bloc.add(ResendOtpButtonEvent(
          phoneNumber: '1234567890', email: '', isByEmail: false)),
      expect: () => [VerifyOtpErrorState(errorMessage: 'Resend Failed')],
    );
  });
}
