part of 'get_graph_element_bloc.dart';

@immutable
sealed class GetGraphElementState extends Equatable {}

final class GetGraphElementInitial extends GetGraphElementState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

final class GetGraphElementLoadingState extends GetGraphElementState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetGraphElementErrorState extends GetGraphElementState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetGraphElementSuccessState extends GetGraphElementState {
  final List<GraphEntity> graphList;

  GetGraphElementSuccessState({required this.graphList});
  @override
  // TODO: implement props
  List<Object?> get props => [graphList];
}
