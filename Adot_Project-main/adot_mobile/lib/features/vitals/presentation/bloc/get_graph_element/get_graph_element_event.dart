part of 'get_graph_element_bloc.dart';

@immutable
sealed class GetGraphElementEvent {}

class GetWeightGraphElementEvent extends GetGraphElementEvent {
  final int month;
  final int year;

  GetWeightGraphElementEvent({required this.month, required this.year});
}

class GetSugarGraphElementEvent extends GetGraphElementEvent {
  final int month;
  final int year;

  GetSugarGraphElementEvent({required this.month, required this.year});
}

class GetBloodGraphElementEvent extends GetGraphElementEvent {
  final int month;
  final int year;

  GetBloodGraphElementEvent({required this.month, required this.year});
}
