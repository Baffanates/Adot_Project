// import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_user_entity.dart';

// class ChatUserModel extends ChatUser {
//   ChatUserModel(
//       {required super.id,
//       required super.participants,
//       required super.createdAt,
//       required super.updatedAt,
//       required super.v,
//       required super.latestMessage});

//   factory ChatUserModel.fromJson(Map<String, dynamic> json) => ChatUserModel(
//         id: json["_id"],
//         participants: List<Participant>.from(
//             json["participants"].map((x) => ParticipantModel.fromJson(x))),
//         createdAt: DateTime.parse(json["createdAt"]),
//         updatedAt: DateTime.parse(json["updatedAt"]),
//         v: json["__v"],
//         latestMessage: LatestMessageModel.fromJson(json["latestMessage"]),
//       );

//   // Map<String, dynamic> toJson() => {
//   //     "_id": id,
//   //     "participants": List<dynamic>.from(participants.map((x) => x.toJson())),
//   //     "createdAt": createdAt.toIso8601String(),
//   //     "updatedAt": updatedAt.toIso8601String(),
//   //     "__v": v,
//   //     "latestMessage": latestMessage.toJson(),
//   // };
// }

// class LatestMessageModel extends LatestMessage {
//   LatestMessageModel({required super.content, required super.updatedAt});
//   factory LatestMessageModel.fromJson(Map<String, dynamic> json) =>
//       LatestMessageModel(
//         content: json["content"],
//         updatedAt: DateTime.parse(json["updatedAt"]),
//       );

//   Map<String, dynamic> toJson() => {
//         "content": content,
//         "updatedAt": updatedAt.toIso8601String(),
//       };
// }

// class ParticipantModel extends Participant {
//   ParticipantModel({
//     required super.user,
//     required super.role,
//     required super.unreadCount,
//     required super.id,
//   });
//   factory ParticipantModel.fromJson(Map<String, dynamic> json) =>
//       ParticipantModel(
//         user: UserModel.fromJson(json["user"]),
//         role: json["role"],
//         id: json["_id"],
//         unreadCount: json["unreadCount"],
//       );

//   // Map<String, dynamic> toJson() => {
//   //     "user": user.toJson(),
//   //     "role": role,
//   //     "_id": id,
//   // };
// }

// class UserModel extends User {
//   UserModel(
//       {required super.id,
//       required super.firstName,
//       required super.lastName,
//       super.profileImage});
//   factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
//         id: json["_id"],
//         firstName: json["firstName"],
//         lastName: json["lastName"],
//         profileImage: json["profileImage"],
//       );

//   Map<String, dynamic> toJson() => {
//         "_id": id,
//         "firstName": firstName,
//         "lastName": lastName,
//         "profileImage": profileImage,
//       };
// }
