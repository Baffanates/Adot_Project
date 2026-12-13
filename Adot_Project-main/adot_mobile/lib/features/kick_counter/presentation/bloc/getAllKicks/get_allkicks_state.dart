part of 'get_allkicks_bloc.dart';

@immutable
sealed class GetAllkicksState extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllkicksInitial extends GetAllkicksState {}

final class GetAllkicksSuccessState extends GetAllkicksState {
  final List<KickEntity> kicks;

  GetAllkicksSuccessState({required this.kicks});
  @override
  List<Object?> get props => [kicks];
}

final class GetAllkicksErrorState extends GetAllkicksState {}

final class GetAllkicksLoadingState extends GetAllkicksState {}
