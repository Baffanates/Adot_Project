part of 'get_all_weight_list_bloc.dart';

@immutable
sealed class GetAllWeightListEvent {}

class GetAllWeightListEventImp extends GetAllWeightListEvent {}

class GetAllWeightListEventOther extends GetAllWeightListEvent {}
