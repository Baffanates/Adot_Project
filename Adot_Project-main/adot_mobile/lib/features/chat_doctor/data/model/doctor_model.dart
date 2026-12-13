// import 'package:adot_mobile/features/chat_doctor/domain/entities/doctor_entity.dart';

// class DoctorEntityModel extends DoctorEntity {
//   DoctorEntityModel(
//       {required super.id,
//       required super.doctor,
//       required super.patient,
//       required super.hiv,
//       required super.vdrl,
//       required super.hbsag,
//       required super.pelvimetry,
//       required super.abortion,
//       required super.numberOfAbortion,
//       required super.svd,
//       required super.cs,
//       required super.requestStatus,
//       required super.createdAt,
//       required super.updatedAt,
//       required super.conversationId,
//       required super.v});

//   factory DoctorEntityModel.fromJson(Map<String, dynamic> json) =>
//       DoctorEntityModel(
//         id: json["_id"],
//         doctor: DoctorModel.fromJson(json["doctor"]),
//         patient: json["patient"],
//         hiv: json["HIV"],
//         vdrl: json["VDRL"],
//         hbsag: json["HBSAG"],
//         pelvimetry: json["Pelvimetry"],
//         abortion: json["abortion"],
//         numberOfAbortion: json["numberOfAbortion"],
//         svd: json["SVD"],
//         cs: json["CS"],
//         requestStatus: json["requestStatus"],
//         createdAt: DateTime.parse(json["createdAt"]),
//         updatedAt: DateTime.parse(json["updatedAt"]),
//         conversationId: json["conversationId"],
//         v: json["__v"],
//       );

//   // Map<String, dynamic> toJson() => {
//   //       "_id": id,
//   //       "doctor": doctor.toJson(),
//   //       "patient": patient,
//   //       "HIV": hiv,
//   //       "VDRL": vdrl,
//   //       "HBSAG": hbsag,
//   //       "Pelvimetry": pelvimetry,
//   //       "abortion": abortion,
//   //       "numberOfAbortion": numberOfAbortion,
//   //       "SVD": svd,
//   //       "CS": cs,
//   //       "sharedData": sharedData.toJson(),
//   //       "requestStatus": requestStatus,
//   //       "createdAt": createdAt.toIso8601String(),
//   //       "updatedAt": updatedAt.toIso8601String(),
//   //       "__v": v,
//   //     };
// }

// class DoctorModel extends Doctor {
//   DoctorModel(
//       {required super.id,
//       required super.firstName,
//       required super.lastName,
//       required super.email,
//       required super.password,
//       required super.isActive,
//       required super.isVerified,
//       required super.timeAvailablity,
//       required super.createdAt,
//       required super.updatedAt,
//       required super.fieldOfSpecialization,
//       required super.yearOfExperince,
//       required super.hospitalName});

//   factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
//         id: json["_id"],
//         firstName: json["firstName"],
//         lastName: json["lastName"],
//         email: json["email"],
//         password: json["password"],
//         isActive: json["isActive"],
//         isVerified: json["isVerified"],
//         timeAvailablity: json["timeAvailablity"],
//         createdAt: DateTime.parse(json["createdAt"]),
//         updatedAt: DateTime.parse(json["updatedAt"]),
//         fieldOfSpecialization: json["fieldOfSpecialization"],
//         yearOfExperince: json["yearOfExperince"],
//         hospitalName: json["hospitalName"],
//       );

//   Map<String, dynamic> toJson() => {
//         "_id": id,
//         "firstName": firstName,
//         "lastName": lastName,
//         "email": email,
//         "password": password,
//         "isActive": isActive,
//         "isVerified": isVerified,
//         "timeAvailablity": timeAvailablity,
//         "createdAt": createdAt.toIso8601String(),
//         "updatedAt": updatedAt.toIso8601String(),
//         "fieldOfSpecialization": fieldOfSpecialization,
//         "yearOfExperince": yearOfExperince,
//         "hospitalName": hospitalName,
//       };
// }
