import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/dashboard/domain/entities/pregnancy_data_entity.dart';
import 'package:adot_mobile/features/dashboard/domain/usecases/get_pregnancy_data_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'pregnancy_data_event.dart';
part 'pregnancy_data_state.dart';

class PregnancyDataBloc extends Bloc<PregnancyDataEvent, PregnancyDataState> {
  GetPregnancyDataUseCase getPregnancyDataUseCase;
  PregnancyDataBloc(this.getPregnancyDataUseCase)
      : super(PregnancyDataInitial()) {
    on<GetPregnancyDataEvent>(_getPregnancyData);
  }

  void _getPregnancyData(
      GetPregnancyDataEvent event, Emitter<PregnancyDataState> emit) async {
    emit(PregnancyDataLoading());

    final response = await getPregnancyDataUseCase(NoParams());

    response.fold(
      (l) => emit(PregnancyDataLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(PregnancyDataLoaded(pregnancyData: r)),
    );
  }
}
