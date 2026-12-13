import 'package:equatable/equatable.dart';

class SugarLevelEntity extends Equatable {
  String? userId;
  String unit;
  int value;
  String? flag;
  int? min;
  int? max;
  DateTime createdAt;
  DateTime? updatedAt;
  String? id;
  SugarLevelEntity(
      {this.id,
      this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.value,
      this.flag,
      this.max,
      this.min});

  @override
  List<Object?> get props => [id, userId, unit, value, createdAt, updatedAt];
}
