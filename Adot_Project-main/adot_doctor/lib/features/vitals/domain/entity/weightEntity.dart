import 'package:equatable/equatable.dart';

// ignore: must_be_immutable
class WeightEntity extends Equatable {
  String? id;
  String? userId;
  String unit;
  double valueKg;
  double valueLb;
  String? flag;
  int? min;
  int? max;
  int? trimester;
  DateTime createdAt;
  DateTime? updatedAt;
  WeightEntity(
      {this.id,
      this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.valueKg,
      required this.valueLb,
      this.flag,
      this.max,
      this.min,
      this.trimester});

  @override
  List<Object?> get props =>
      [id, userId, unit, valueLb, valueKg, createdAt, updatedAt];
}
