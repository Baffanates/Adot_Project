part of 'get_all_journal_bloc.dart';

@immutable
sealed class GetAllJournalEvent {}

class GetAllJournalEventImp extends GetAllJournalEvent {}

class GetSearchedEventImp extends GetAllJournalEvent {
  final String query;

  GetSearchedEventImp({required this.query});
}
