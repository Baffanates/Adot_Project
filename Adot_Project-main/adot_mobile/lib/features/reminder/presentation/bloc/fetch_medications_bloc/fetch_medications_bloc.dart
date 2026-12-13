import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/get_medication_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'fetch_medications_event.dart';
part 'fetch_medications_state.dart';

class FetchMedicationsBloc
    extends Bloc<FetchMedicationsEvent, FetchMedicationsState> {
  GetMedicationsUseCase getMedicationUseCase;

  FetchMedicationsBloc(this.getMedicationUseCase)
      : super(FetchMedicationsInitial()) {
    on<FetchMedicationsBlocEvent>((event, emit) async {
      emit(FetchMedicationsLoading());

      final result = await getMedicationUseCase.call(NoParams());

      result.fold((l) => emit(FetchMedicationsFailure()), (r) {
        return emit(FetchMedicationsSuccess(r));
      });
    });
  }
}
