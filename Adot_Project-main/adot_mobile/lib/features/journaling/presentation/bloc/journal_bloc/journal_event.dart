part of 'journal_bloc.dart';

@immutable
sealed class JournalEvent {}

class AddJournalEvent extends JournalEvent {
  final String title;
  final String content;
  final List<String>? image;
  final String? voice;

  AddJournalEvent(
      {required this.title, required this.content, this.image, this.voice});
}

class EditJournalEvent extends JournalEvent {
  final String title;
  final String content;
  final List<String>? image;
  final List<String>? imageArray;
  final String? voice;
  final String? id;

  EditJournalEvent(
      {required this.title,
      required this.content,
      this.image,
      this.imageArray,
      this.voice,
      required this.id});
}

class DeleteJournalEvent extends JournalEvent {
  final String id;
  DeleteJournalEvent({required this.id});
}
