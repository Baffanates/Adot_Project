import 'package:adot_doctor/features/appointment/domain/entity/checklist_item_entity.dart';

class CheckListModel extends ChecklistItemEntity {
  CheckListModel(
      {required super.description, required super.completed, super.id});
  factory CheckListModel.fromJson(Map<String, dynamic> json) {
    return CheckListModel(
      id: json['_id'],
      description: json['description'],
      completed: json['completed'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'description': description,
      'completed': completed,
    };
  }
}
