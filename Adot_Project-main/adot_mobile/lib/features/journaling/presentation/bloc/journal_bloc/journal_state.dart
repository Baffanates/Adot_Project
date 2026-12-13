part of 'journal_bloc.dart';

@immutable
sealed class JournalState extends Equatable {}

final class JournalInitial extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class AddJournalLoadingState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddJournalSuccessState extends JournalState {
  final JournalEntity journalEntity;

  AddJournalSuccessState({required this.journalEntity});
  @override
  // TODO: implement props

  List<Object?> get props => [];
}

class AddJournalFailedState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditJournalSuccessState extends JournalState {
  final JournalEntity journalEntity;

  EditJournalSuccessState({required this.journalEntity});
  @override
  // TODO: implement props

  List<Object?> get props => [journalEntity];
}

class EditJournalFailedState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditJournalLoadingState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class DeleteJournalSuccessState extends JournalState {
  @override
  // TODO: implement props

  List<Object?> get props => [];
}

class DeleteJournalFailedState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class DeleteJournalLoadingState extends JournalState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
