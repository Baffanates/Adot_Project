part of 'get_all_sugar_level_list_bloc.dart';

@immutable
sealed class GetAllSugarLevelListEvent {}

class GetAllSugarLevelListEventImp extends GetAllSugarLevelListEvent {}

class GetAllSugarLevelListEventOther extends GetAllSugarLevelListEvent {}
