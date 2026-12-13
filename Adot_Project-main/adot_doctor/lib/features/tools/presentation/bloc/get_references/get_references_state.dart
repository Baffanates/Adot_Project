part of 'get_references_bloc.dart';

@immutable
sealed class GetReferencesState {}

final class GetReferencesInitial extends GetReferencesState {}

final class GetReferencesLoading extends GetReferencesState {}

final class GetReferencesLoaded extends GetReferencesState {
  final List<ReferenceEntity> references;

  GetReferencesLoaded(this.references);
}

final class GetReferencesError extends GetReferencesState {
  final String errorMessage;

  GetReferencesError(this.errorMessage);
}
