import 'package:equatable/equatable.dart';

class GraphEntity extends Equatable {
  final int day;
  final double averageValue;
  GraphEntity({required this.averageValue, required this.day});
  @override
  // TODO: implement props
  List<Object?> get props => [day, averageValue];
}
