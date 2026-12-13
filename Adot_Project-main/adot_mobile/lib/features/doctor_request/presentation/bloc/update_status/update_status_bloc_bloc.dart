import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'update_status_bloc_event.dart';
part 'update_status_bloc_state.dart';

class UpdateStatusBlocBloc extends Bloc<UpdateStatusBlocEvent, UpdateStatusBlocState> {

  UpdateStatusUsecase updateStatusUsecase;
  UpdateStatusBlocBloc(this.updateStatusUsecase) : super(UpdateStatusBlocInitial()) {
    on<UpdateStatusEvent>((event, emit) async {
      emit(UpdateStatusBlocLoading());
      final response = await updateStatusUsecase(event.params);
        response.fold((failure) {
          emit(UpdateStatusBlocError(failure.errorMessage));
        }, (message) {
          emit(UpdateStatusBlocLoaded("Status updated successfully!"));
        }); 
    });
  }
}
