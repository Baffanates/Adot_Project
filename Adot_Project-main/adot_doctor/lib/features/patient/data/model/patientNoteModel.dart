import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';

class PatientNoteModel extends PatientNoteEntity {
  PatientNoteModel(
      {required super.id,
      required super.note,
      required super.doctor,
      required super.title,
      required super.patient,
      required super.createdAt,
      required super.updatedAt,
      required super.v});

  factory PatientNoteModel.fromJson(Map<String, dynamic> json) =>
      PatientNoteModel(
        id: json["_id"],
        note: json["note"],
        doctor: json["doctor"],
        title: json["title"],
        patient: json["patient"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "note": note,
        "doctor": doctor,
        "title": title,
        "patient": patient,
        "createdAt": createdAt.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
      };
}
