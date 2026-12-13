import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/pregnancy_data_entity.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_pregnancy_data_usecase.dart';
import 'package:bloc_test/bloc_test.dart';

import 'pregnancy_data_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<GetPregnancyDataUseCase>()])
void main() {
  late PregnancyDataBloc pregnancyDataBloc;
  late MockGetPregnancyDataUseCase mockGetPregnancyDataUseCase;

  setUp(() {
    mockGetPregnancyDataUseCase = MockGetPregnancyDataUseCase();
    pregnancyDataBloc = PregnancyDataBloc(mockGetPregnancyDataUseCase);
  });

  group('PregnancyDataBloc', () {
    final tPregnancyData = PregnancyDataEntity(
        weekOfPregnancy: 1,
        trimester: 1,
        months: 1,
        remainingDays: 1,
        progressPercent: 1,
        smallImageUrl: 'smallImageUrl',
        largeImageUrl: 'largeImageUrl');
    final tErrorMessage = 'Test error message';

    blocTest<PregnancyDataBloc, PregnancyDataState>(
      'emits [PregnancyDataLoading, PregnancyDataLoaded] '
      'when GetPregnancyDataEvent is added',
      build: () {
        when(mockGetPregnancyDataUseCase(any))
            .thenAnswer((_) async => Right(tPregnancyData));
        return pregnancyDataBloc;
      },
      act: (bloc) => bloc.add(GetPregnancyDataEvent()),
      expect: () => [
        isA<PregnancyDataLoading>(),
        isA<PregnancyDataLoaded>(),
      ],
    );

    blocTest<PregnancyDataBloc, PregnancyDataState>(
      'emits [PregnancyDataLoading, PregnancyDataLoadingFailed] '
      'when GetPregnancyDataEvent is added and there is an error',
      build: () {
        when(mockGetPregnancyDataUseCase(any)).thenAnswer(
            (_) async => Left(ServerFailure(errorMessage: tErrorMessage)));
        return pregnancyDataBloc;
      },
      act: (bloc) => bloc.add(GetPregnancyDataEvent()),
      expect: () => [
        isA<PregnancyDataLoading>(),
        isA<PregnancyDataLoadingFailed>(),
      ],
    );
  });
}
