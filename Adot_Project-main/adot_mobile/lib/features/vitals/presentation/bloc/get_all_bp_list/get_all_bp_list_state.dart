part of 'get_all_bp_list_bloc.dart';

@immutable
sealed class GetAllBpListState extends Equatable {}

final class GetAllBpListInitial extends GetAllBpListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllBPListLoadingState extends GetAllBpListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllBPListSuccessState extends GetAllBpListState {
  final List<BloodPressureEntity> bpList;
  GetAllBPListSuccessState({required this.bpList});
  @override
  // TODO: implement props
  List<Object?> get props => [bpList];
}

final class GetAllBPListErrorState extends GetAllBpListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
