part of 'vitals_bloc.dart';

@immutable
sealed class VitalsState extends Equatable {
  const VitalsState();

  @override
  List<Object> get props => [];
}

final class VitalsInitial extends VitalsState {}

class AddWeightSuccessState extends VitalsState {}

class AddWeightLoadingState extends VitalsState {}

class AddWeightFailedState extends VitalsState {}

class EditWeightLoadingState extends VitalsState {}

class EditWeightSuccessState extends VitalsState {}

class EditWeightFailedState extends VitalsState {}

class DeleteWeightFailedState extends VitalsState {}

class DeleteWeightSuccessState extends VitalsState {}

class DeleteWeightLoadingState extends VitalsState {}
