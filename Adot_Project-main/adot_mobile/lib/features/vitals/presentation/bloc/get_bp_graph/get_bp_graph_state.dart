part of 'get_bp_graph_bloc.dart';

@immutable
sealed class GetBpGraphState {}

final class GetBpGraphInitial extends GetBpGraphState {}

final class GetBpGraphLoadingState extends GetBpGraphState {}

final class GetBpGraphFailedState extends GetBpGraphState {}

final class GetBpGraphSuccessState extends GetBpGraphState {
  final List<BpGraphEntity> points;

  GetBpGraphSuccessState({required this.points});
}
