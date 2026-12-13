import 'dart:async';
import 'dart:core';

import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/add_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/delete_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/edit_journal_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'journal_event.dart';
part 'journal_state.dart';

class JournalBloc extends Bloc<JournalEvent, JournalState> {
  final AddJournalUsecase addJournalUsecase;
  final EditJournalUsecase editJournalUsecase;
  final DeleteJournalUsecase deleteJournalUsecase;

  JournalBloc(
      {required this.deleteJournalUsecase,
      required this.addJournalUsecase,
      required this.editJournalUsecase})
      : super(JournalInitial()) {
    on<AddJournalEvent>(addJournalEvent);
    on<EditJournalEvent>(editJournalEvent);
    on<DeleteJournalEvent>(deleteJournalEvent);
  }

  FutureOr<void> addJournalEvent(
      AddJournalEvent event, Emitter<JournalState> emit) async {
    emit(AddJournalLoadingState());
    final result = await addJournalUsecase(AddJournalParams(
        title: event.title,
        content: event.content,
        image: event.image,
        voice: event.voice));
    result.fold((l) => emit(AddJournalFailedState()),
        (r) => emit(AddJournalSuccessState(journalEntity: r)));
  }

  FutureOr<void> editJournalEvent(
      EditJournalEvent event, Emitter<JournalState> emit) async {
    emit(EditJournalLoadingState());
    final result = await editJournalUsecase(EditJournalParams(
        title: event.title,
        content: event.content,
        journalId: event.id!,
        image: event.image,
        imageArray: event.imageArray,
        voice: event.voice));
    result.fold((l) => emit(EditJournalFailedState()),
        (r) => emit(EditJournalSuccessState(journalEntity: r)));
  }

  FutureOr<void> deleteJournalEvent(
      DeleteJournalEvent event, Emitter<JournalState> emit) async {
    emit(DeleteJournalLoadingState());
    final result = await deleteJournalUsecase(DeleteJournalParam(id: event.id));
    result.fold((l) => emit(DeleteJournalFailedState()),
        (r) => emit(DeleteJournalSuccessState()));
  }
}
