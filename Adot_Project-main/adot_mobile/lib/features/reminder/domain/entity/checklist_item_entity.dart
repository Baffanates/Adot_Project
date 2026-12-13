class ChecklistItemEntity {
  ChecklistItemEntity({
    this.id,
    required this.description,
    required this.completed,
  });

  String? id;
  String description;
  bool completed;
}
