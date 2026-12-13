part of 'contractions_bloc.dart';

@immutable
sealed class ContractionsState extends Equatable {}

final class ContractionsInitial extends ContractionsState {
  ContractionsInitial();

  @override
  List<Object?> get props => [];
}

final class ContractionsLoaded extends ContractionsState {
  List<ContractionTimerEntity> recordedTimers;
  int globalTimer;

  ContractionsLoaded({
    required this.recordedTimers,
    required this.globalTimer,
  });

  ContractionsLoaded copyWith() {
    return ContractionsLoaded(
      recordedTimers: recordedTimers,
      globalTimer: globalTimer - 1,
    );
  }

  @override
  List<Object?> get props => [
        ...recordedTimers,
        globalTimer,
      ];
}

final class ContractionsSaved extends ContractionsState {
  ContractionsSaved();

  @override
  List<Object?> get props => [];
}
