part of 'pregnancy_data_bloc.dart';

@immutable
sealed class PregnancyDataState extends Equatable {}

final class PregnancyDataInitial extends PregnancyDataState {
  @override
  List<Object?> get props => [];
}

final class PregnancyDataLoading extends PregnancyDataState {
  @override
  List<Object?> get props => [];
}

final class PregnancyDataLoaded extends PregnancyDataState {
  PregnancyDataEntity pregnancyData;
  PregnancyDataLoaded({required this.pregnancyData});

  @override
  List<Object?> get props => [];
}

final class PregnancyDataLoadingFailed extends PregnancyDataState {
  String errorMessage;
  PregnancyDataLoadingFailed({required this.errorMessage});

  @override
  List<Object?> get props => [];
}
