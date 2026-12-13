import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';

class ChatListModel extends ChatList {
  ChatListModel({required super.id, required super.messages});
  factory ChatListModel.fromJson(Map<String, dynamic> json) => ChatListModel(
        id: IdModel.fromJson(json["_id"]),
        messages: List<Message>.from(
            json["messages"].map((x) => MessageModel.fromJson(x))),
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

class MessageModel extends Message {
  MessageModel(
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

  factory MessageModel.fromJson(Map<String, dynamic> json) => MessageModel(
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
        "updatedAt": updatedAt!.toIso8601String(),
        "__v": v,
      };
}
