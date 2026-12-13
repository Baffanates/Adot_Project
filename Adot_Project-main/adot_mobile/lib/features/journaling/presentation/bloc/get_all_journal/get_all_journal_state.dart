part of 'get_all_journal_bloc.dart';

@immutable
sealed class GetAllJournalState implements Equatable {}

final class GetAllJournalInitial extends GetAllJournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];

  @override
  // TODO: implement stringify
  bool? get stringify => true;
}

class GetAllJournalLoadingState extends GetAllJournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];

  @override
  // TODO: implement stringify
  bool? get stringify => true;
}

class GetAllJournalSuccessState extends GetAllJournalState {
  final List<JournalEntity> journals;

  GetAllJournalSuccessState({required this.journals});

  @override
  // TODO: implement props
  List<Object?> get props => [journals];

  @override
  // TODO: implement stringify
  bool? get stringify => true;
}

class GetAllJournalFailedState extends GetAllJournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];

  @override
  // TODO: implement stringify
  bool? get stringify => true;
}
