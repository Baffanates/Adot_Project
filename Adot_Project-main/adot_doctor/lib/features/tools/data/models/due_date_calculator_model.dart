import 'package:adot_doctor/features/tools/domain/entities/due_date_calculator_entity.dart';

class DueDateCalculatorModel extends DueDateCalculatorEntity {
  DueDateCalculatorModel({required super.dueDate});

  factory DueDateCalculatorModel.fromJson(Map<String, dynamic> json) {
    return DueDateCalculatorModel(
      dueDate: DateTime.parse(json['dueDate']),
    );
  }
}
