part of 'get_bp_graph_bloc.dart';

@immutable
sealed class GetBpGraphEvent {}

class GetBpGraphEventImp extends GetBpGraphEvent {
  final int month;
  final int year;

  GetBpGraphEventImp({required this.month, required this.year});
}
