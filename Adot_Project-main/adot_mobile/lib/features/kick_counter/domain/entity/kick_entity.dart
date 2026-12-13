import 'package:equatable/equatable.dart';

class KickEntity extends Equatable {
  final String? id;
  final int count;
  final DateTime? createdAt;

  const KickEntity({this.id, required this.count, this.createdAt});

  @override
  // TODO: implement props
  List<Object?> get props => [id, count, createdAt];
}
