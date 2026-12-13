part of 'get_all_weight_list_bloc.dart';

@immutable
sealed class GetAllWeightListState extends Equatable {}

final class GetAllWeightListInitial extends GetAllWeightListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllWeightListLoadingState extends GetAllWeightListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

final class GetAllWeightListSuccessState extends GetAllWeightListState {
  final List<WeightEntity> weightEntity;
  GetAllWeightListSuccessState({required this.weightEntity});
  @override
  // TODO: implement props
  List<Object?> get props => [weightEntity];
}

final class GetAllWeightListErrorState extends GetAllWeightListState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
