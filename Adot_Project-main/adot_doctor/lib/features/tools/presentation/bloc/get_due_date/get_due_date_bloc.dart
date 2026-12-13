import 'package:adot_doctor/features/tools/domain/entities/due_date_calculator_entity.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_due_date_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_due_date_event.dart';
part 'get_due_date_state.dart';

class GetDueDateBloc extends Bloc<GetDueDateEvent, GetDueDateState> {
  GetDueDateUseCase getDueDateUseCase;

  GetDueDateBloc(this.getDueDateUseCase) : super(GetDueDateInitial()) {
    on<GetDueDateEvent>(_onGetContraction);
  }

  void _onGetContraction(
      GetDueDateEvent event, Emitter<GetDueDateState> emit) async {
    emit(GetDueDateLoading());

    final response = await getDueDateUseCase(event.params);

    response.fold(
      (l) => emit(GetDueDateLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(GetDueDateLoaded(dueDateCalculatorEntity: r)),
    );
  }
}
