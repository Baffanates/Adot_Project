import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/tools/domain/entities/reference_entity.dart';
import 'package:adot_doctor/features/tools/domain/usecases/get_references_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'get_references_event.dart';
part 'get_references_state.dart';

class GetReferencesBloc extends Bloc<GetReferencesEvent, GetReferencesState> {
  GetReferencesUseCase getReferencesUseCase;

  GetReferencesBloc(this.getReferencesUseCase) : super(GetReferencesInitial()) {
    on<GetReferencesBlocEvent>((event, emit) async {
      emit(GetReferencesLoading());

      final response = await getReferencesUseCase(NoParams());

      response.fold(
        (l) => emit(GetReferencesError(l.errorMessage)),
        (r) => emit(GetReferencesLoaded(r)),
      );
    });
  }
}
