part of 'sugar_bloc_bloc.dart';

@immutable
sealed class SugarBlocEvent {}

class AddSugarLevelEvent extends SugarBlocEvent {
  final String unit;
  final int value;
  final DateTime createdAt;

  AddSugarLevelEvent(
      {required this.unit, required this.value, required this.createdAt});
}

class EditSugarLevelEvent extends SugarBlocEvent {
  final String unit;
  final int value;
  final DateTime updatedAt;
  final String id;
  final DateTime createdAt;

  EditSugarLevelEvent(
      {required this.id,
      required this.unit,
      required this.value,
      required this.createdAt,
      required this.updatedAt});
}

class DeleteSugarLevelEvent extends SugarBlocEvent {
  final String id;

  DeleteSugarLevelEvent({required this.id});
}
