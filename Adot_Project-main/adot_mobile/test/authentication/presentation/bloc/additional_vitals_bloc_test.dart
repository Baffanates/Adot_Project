import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/authentication/domain/entities/additional_vitals_entity.dart';
import 'package:adot_mobile/features/authentication/domain/usecases/additional_vitals_usecase.dart';
import 'package:adot_mobile/features/authentication/presentation/bloc/additional_vitals/additional_vitals_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'additional_vitals_bloc_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<AdditionalVitalsUseCase>(),
])
void main() {
  late MockAdditionalVitalsUseCase mockAdditionalVitalsUseCase;
  late AdditionalVitalsBloc additionalVitalsBloc;

  setUp(() {
    mockAdditionalVitalsUseCase = MockAdditionalVitalsUseCase();
    additionalVitalsBloc = AdditionalVitalsBloc(mockAdditionalVitalsUseCase);
  });

  group('AdditionalVitalsBloc', () {
    final testAdditionalVitalsParams = AdditionalVitalsParams(
      lastMentrualCycle: DateTime.now(),
      bloodType: 'O+',
      dueDate: DateTime.now(),
      selectedWeek: 10,
      isDiabetic: false,
      isHypertensive: false,
      isHypotensive: false,
      birthDate: DateTime.now(),
      numberOfChildren: 2,
      firstUltraSoundDate: DateTime.now(),
    );

    blocTest<AdditionalVitalsBloc, AdditionalVitalsFormState>(
      'emits [AdditionalVitalsLoading, AdditionalVitalsSuccess] when AdditionalVitalsUseCase succeeds',
      build: () {
        // Mock the successful case
        when(mockAdditionalVitalsUseCase(any))
            .thenAnswer((_) async => Right(AdditionalVitalsEntity()));
        return additionalVitalsBloc;
      },
      act: (bloc) => bloc.add(AdditionalVitalsEvent(
          additionalVitalsParams: testAdditionalVitalsParams)),
      expect: () => [AdditionalVitalsLoading(), AdditionalVitalsSuccess()],
    );

    blocTest<AdditionalVitalsBloc, AdditionalVitalsFormState>(
      'emits [AdditionalVitalsLoading, AdditionalVitalsFailed] when AdditionalVitalsUseCase fails',
      build: () {
        // Mock the failing case
        when(mockAdditionalVitalsUseCase(any)).thenAnswer((_) async => Left(
            ServerFailure(errorMessage: 'Failed to send additional vitals')));
        return additionalVitalsBloc;
      },
      act: (bloc) => bloc.add(AdditionalVitalsEvent(
          additionalVitalsParams: testAdditionalVitalsParams)),
      expect: () => [
        AdditionalVitalsLoading(),
        AdditionalVitalsFailed(errorMessage: 'Failed to send additional vitals')
      ],
    );
  });
}
