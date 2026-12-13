import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';

class ChatListModel extends ChatList {
  ChatListModel({required super.messages, required super.doctor});

  factory ChatListModel.fromJson(Map<String, dynamic> json) => ChatListModel(
        messages: List<ChatListMessage>.from(
            json["messages"].map((x) => ChatListMessageModel.fromJson(x))),
        doctor: DoctorModel.fromJson(json["doctor"]),
      );

  // Map<String, dynamic> toJson() => {
  //       "messages": List<dynamic>.from(messages.map((x) => x.toJson())),
  //       "doctor": doctor.toJson(),
  //     };
}

class DoctorModel extends Doctor {
  DoctorModel(
      {required super.id,
      required super.conversationId,
      required super.firstName,
      required super.lastName,
      required super.phoneNumber,
      required super.profileImage});
  factory DoctorModel.fromJson(Map<String, dynamic> json) => DoctorModel(
        id: json["_id"],
        conversationId: json["conversationId"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        phoneNumber: json["phoneNumber"],
        profileImage: json["profileImage"],
      );

  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "phoneNumber": phoneNumber,
        "profileImage": profileImage,
      };
}

class ChatListMessageModel extends ChatListMessage {
  ChatListMessageModel({required super.id, required super.messages});
  factory ChatListMessageModel.fromJson(Map<String, dynamic> json) =>
      ChatListMessageModel(
        id: IdModel.fromJson(json["_id"]),
        messages: List<MessageMessage>.from(
            json["messages"].map((x) => MessageMessageModel.fromJson(x))),
      );

  // Map<String, dynamic> toJson() => {
  //     "_id": id.toJson(),
  //     "messages": List<dynamic>.from(messages.map((x) => x.toJson())),
  // };
}

class IdModel extends Id {
  IdModel({required super.year, required super.month, required super.day});

  factory IdModel.fromJson(Map<String, dynamic> json) => IdModel(
        year: json["year"],
        month: json["month"],
        day: json["day"],
      );

  Map<String, dynamic> toJson() => {
        "year": year,
        "month": month,
        "day": day,
      };
}

class MessageMessageModel extends MessageMessage {
  MessageMessageModel(
      {required super.id,
      required super.sender,
      required super.receiver,
      required super.senderType,
      required super.receiverType,
      required super.conversation,
      required super.content,
      required super.createdAt,
      required super.updatedAt,
      required super.v});

  factory MessageMessageModel.fromJson(Map<String, dynamic> json) =>
      MessageMessageModel(
        id: json["_id"],
        sender: json["sender"],
        receiver: json["receiver"],
        senderType: json["senderType"],
        receiverType: json["receiverType"],
        conversation: json["conversation"],
        content: json["content"],
        createdAt: DateTime.parse(json["createdAt"]),
        updatedAt: DateTime.parse(json["updatedAt"]),
        v: json["__v"],
      );

  Map<String, dynamic> toJson() => {
        "_id": id,
        "sender": sender,
        "receiver": receiver,
        "senderType": senderType,
        "receiverType": receiverType,
        "conversation": conversation,
        "content": content,
        "createdAt": createdAt!.toIso8601String(),
        "updatedAt": updatedAt.toIso8601String(),
        "__v": v,
      };
}
