import 'package:equatable/equatable.dart';

class JournalEntity extends Equatable {
  String? id;
  String title;
  String content;
  List<String>? imageArray;
  List<String>? image;
  String? voiceUrl;
  String? imageUrl;
  String? userId;
  String? voice;
  DateTime? createdAt;
  DateTime? updatedAt;

  JournalEntity({
    this.id,
    required this.title,
    required this.content,
    this.imageArray,
    this.voiceUrl,
    this.imageUrl,
    this.userId,
    this.voice,
    this.createdAt,
    this.updatedAt,
    this.image,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, title, content];
}
