import 'dart:async';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/get_journal_usecase.dart';
import 'package:adot_mobile/features/journaling/domain/usecases/search_journal_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'get_all_journal_event.dart';
part 'get_all_journal_state.dart';

class GetAllJournalBloc extends Bloc<GetAllJournalEvent, GetAllJournalState> {
  GetJournalUsecase getJournalUsecase;
  SearchJournalUsecase searchJournalUsecase;
  GetAllJournalBloc(
      {required this.searchJournalUsecase, required this.getJournalUsecase})
      : super(GetAllJournalInitial()) {
    on<GetAllJournalEventImp>(getAllJournalEventImp);
    on<GetSearchedEventImp>(getSearchedEventImp);
  }

  FutureOr<void> getAllJournalEventImp(
      GetAllJournalEventImp event, Emitter<GetAllJournalState> emit) async {
    emit(GetAllJournalLoadingState());
    final result = await getJournalUsecase(GetJournalParam());
    result.fold(
        (l) => emit(GetAllJournalFailedState()),
        (r) => emit(
              GetAllJournalSuccessState(journals: r),
            ));
  }

  FutureOr<void> getSearchedEventImp(
      GetSearchedEventImp event, Emitter<GetAllJournalState> emit) async {
    emit(GetAllJournalLoadingState());
    final result =
        await searchJournalUsecase(SearchJournalParam(query: event.query));
    result.fold((l) => emit(GetAllJournalFailedState()),
        (r) => emit(GetAllJournalSuccessState(journals: r)));
  }
}
