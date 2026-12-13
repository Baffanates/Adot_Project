part of 'sugar_bloc_bloc.dart';

@immutable
sealed class SugarBlocState extends Equatable {}

final class SugarBlocInitial extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

//Add state
class AddSugarLevelLoadingState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddSugarLevelSuccessState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class AddSugarLevelFailedState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

//deleteState
class DeleteSugarLevelLoadingState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class DeleteSugarLevelFailedState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class DeleteSugarLevelSuccessState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

//
//edit
class EditSugarLevelLoadingState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditSugarLevelFailedState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditSugarLevelSuccessState extends SugarBlocState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
