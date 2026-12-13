import 'package:equatable/equatable.dart';

class BloodPressureEntity extends Equatable {
  String? id;
  String? userId;
  String unit;
  int systolic;
  int diastolic;
  DateTime createdAt;
  DateTime? updatedAt;
  int? min;
  int? max;
  String? flag;
  int? sysmin;
  int? sysmax;
  int? diamin;
  int? diamax;
  BloodPressureEntity(
      {this.id,
      this.userId,
      required this.unit,
      required this.createdAt,
      this.updatedAt,
      required this.systolic,
      required this.diastolic,
      this.max,
      this.diamax,
      this.diamin,
      this.flag,
      this.sysmax,
      this.sysmin,
      this.min});

  @override
  List<Object?> get props =>
      [id, userId, unit, systolic, diastolic, createdAt, updatedAt];
}
