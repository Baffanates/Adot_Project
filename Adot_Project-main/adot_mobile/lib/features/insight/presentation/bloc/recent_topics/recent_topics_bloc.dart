import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/domain/usecases/active_channels_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'recent_topics_event.dart';
part 'recent_topics_state.dart';

class RecentTopicsBloc extends Bloc<RecentTopicsEvent, RecentTopicsState> {
  ActiveChannelsUseCase activeChannelsUseCase;

  RecentTopicsBloc(this.activeChannelsUseCase) : super(RecentTopicsInitial()) {
    on<LoadRecentTopicsEvent>(_getActiveChannels);
    on<UpdateRecentTopicsEvent>(_updateActiveChannels);
  }
  void _getActiveChannels(
      LoadRecentTopicsEvent event, Emitter<RecentTopicsState> emit) async {
    emit(RecentTopicsLoading());

    final response =
        await activeChannelsUseCase(ActiveChannelsParams(threshold: 5));

    response.fold(
        (l) => emit(
              RecentTopicsLoadingFailed(errorMessage: l.errorMessage),
            ),
        (r) => emit(RecentTopicsLoaded(topics: r)));
  }

  void _updateActiveChannels(
      UpdateRecentTopicsEvent event, Emitter<RecentTopicsState> emit) async {
    final response =
        await activeChannelsUseCase(ActiveChannelsParams(threshold: 5));

    response.fold((l) => null, (r) => emit(RecentTopicsLoaded(topics: r)));
  }
}
