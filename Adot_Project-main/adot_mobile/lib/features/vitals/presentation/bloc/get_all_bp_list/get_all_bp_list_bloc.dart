import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/domain/usecases/get_blood_pressure_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_all_bp_list_event.dart';
part 'get_all_bp_list_state.dart';

class GetAllBpListBloc extends Bloc<GetAllBpListEvent, GetAllBpListState> {
  final GetBloodPressureListUsecase bloodPressureListUsecase;
  GetAllBpListBloc(this.bloodPressureListUsecase)
      : super(GetAllBpListInitial()) {
    on<GetAllBpListEventImp>(getAllBpListEventImp);
    on<GetAllBpListEventOther>(getAllBpListEventOther);
  }

  FutureOr<void> getAllBpListEventImp(
      GetAllBpListEventImp event, Emitter<GetAllBpListState> emit) async {
    emit(GetAllBPListLoadingState());
    final result = await bloodPressureListUsecase(GetBloodPressureParam());
    result.fold((l) => emit(GetAllBPListErrorState()),
        (r) => emit(GetAllBPListSuccessState(bpList: r)));
  }

  FutureOr<void> getAllBpListEventOther(
      GetAllBpListEventOther event, Emitter<GetAllBpListState> emit) async {
    final result = await bloodPressureListUsecase(GetBloodPressureParam());
    result.fold((l) => emit(GetAllBPListErrorState()),
        (r) => emit(GetAllBPListSuccessState(bpList: r)));
  }
}
