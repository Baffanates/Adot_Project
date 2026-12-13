class ReferenceEntity{
  final String id;
  final String title;
  final String description;
  final String document;
  final String thumbnailImage;

  ReferenceEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.document,
    required this.thumbnailImage,
  });

  ReferenceEntity copyWith({
    String? id,
    String? title,
    String? description,
    String? document,
    String? thumbnailImage,
  }) {
    return ReferenceEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      document: document ?? this.document,
      thumbnailImage: thumbnailImage ?? this.thumbnailImage,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
  
    return other is ReferenceEntity &&
      other.id == id &&
      other.title == title &&
      other.description == description &&
      other.document == document &&
      other.thumbnailImage == thumbnailImage;
  }

  @override
  int get hashCode {
    return id.hashCode ^
      title.hashCode ^
      description.hashCode ^
      document.hashCode ^
      thumbnailImage.hashCode;
  }

}

