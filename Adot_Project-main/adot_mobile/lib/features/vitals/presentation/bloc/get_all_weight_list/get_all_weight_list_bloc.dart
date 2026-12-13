import 'dart:async';

import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';

import 'package:adot_mobile/features/vitals/domain/usecases/get_weight.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_all_weight_list_event.dart';
part 'get_all_weight_list_state.dart';

class GetAllWeightListBloc
    extends Bloc<GetAllWeightListEvent, GetAllWeightListState> {
  final GetWeightListusecase weightListusecase;
  GetAllWeightListBloc(this.weightListusecase)
      : super(GetAllWeightListInitial()) {
    on<GetAllWeightListEventImp>(getAllWeightListEventImp);
    on<GetAllWeightListEventOther>(getAllWeightListEventOther);
  }

  FutureOr<void> getAllWeightListEventImp(GetAllWeightListEventImp event,
      Emitter<GetAllWeightListState> emit) async {
    emit(GetAllWeightListLoadingState());
    final result = await weightListusecase(WeightParam());

    result.fold((l) => emit(GetAllWeightListErrorState()),
        (r) => emit(GetAllWeightListSuccessState(weightEntity: r)));
  }

  FutureOr<void> getAllWeightListEventOther(GetAllWeightListEventOther event,
      Emitter<GetAllWeightListState> emit) async {
    // emit(GetAllWeightListLoadingState());
    final result = await weightListusecase(WeightParam());
    // print(result);
    result.fold((l) => emit(GetAllWeightListErrorState()),
        (r) => emit(GetAllWeightListSuccessState(weightEntity: r)));
  }
}
