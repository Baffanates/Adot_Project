part of 'sugar_level_graph_bloc.dart';

@immutable
sealed class SugarLevelGraphState {}

final class SugarLevelGraphInitial extends SugarLevelGraphState {}

final class SugarLevelGraphLoadingState extends SugarLevelGraphState {}

final class SugarLevelGraphSuccessState extends SugarLevelGraphState {
  final List<GraphEntity> graphs;
  SugarLevelGraphSuccessState({required this.graphs});
}

final class SugarLevelGraphErrorState extends SugarLevelGraphState {
  final String errorMessage;
  SugarLevelGraphErrorState({required this.errorMessage});
}
