part of 'get_all_bp_list_bloc.dart';

@immutable
sealed class GetAllBpListEvent {}

class GetAllBpListEventImp extends GetAllBpListEvent {}

class GetAllBpListEventOther extends GetAllBpListEvent {}
