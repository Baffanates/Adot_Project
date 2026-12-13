part of 'get_all_sugar_level_list_bloc.dart';

@immutable
sealed class GetAllSugarLevelListState extends Equatable {}

final class GetAllSugarLevelListInitial extends GetAllSugarLevelListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllSugarLevelListSuccessState extends GetAllSugarLevelListState {
  final List<SugarLevelEntity> slList;

  GetAllSugarLevelListSuccessState({required this.slList});
  @override
  // TODO: implement props
  List<Object?> get props => [slList];
}

final class GetAllSugarLevelListErrorState extends GetAllSugarLevelListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllSugarLevelListLoadingState extends GetAllSugarLevelListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
