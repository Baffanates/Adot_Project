import 'package:equatable/equatable.dart';

class ChatList extends Equatable {
  List<ChatListMessage> messages;
  final Doctor doctor;

  ChatList({
    required this.messages,
    required this.doctor,
  });
  @override
  List<Object?> get props => [messages, doctor];
}

class Doctor {
  final String id;
  final String conversationId;
  final String firstName;
  final String lastName;
  final dynamic phoneNumber;
  final dynamic profileImage;

  Doctor({
    required this.id,
    required this.conversationId,
    required this.firstName,
    required this.lastName,
    required this.phoneNumber,
    required this.profileImage,
  });
}

class ChatListMessage extends Equatable {
  final Id id;
  final List<MessageMessage> messages;

  ChatListMessage({
    required this.id,
    required this.messages,
  });
  @override
  List<Object?> get props => [id, messages];
}

class Id {
  final int year;
  final int month;
  final int day;

  Id({
    required this.year,
    required this.month,
    required this.day,
  });
}

class MessageMessage extends Equatable {
  final String? id;
  final String sender;
  final String? receiver;
  final String senderType;
  final String receiverType;
  final String conversation;
  final String content;
  final DateTime? createdAt;
  final DateTime updatedAt;
  final int? v;

  MessageMessage({
    this.id,
    required this.sender,
    this.receiver,
    required this.senderType,
    required this.receiverType,
    required this.conversation,
    required this.content,
    this.createdAt,
    required this.updatedAt,
    this.v,
  });
  @override
  List<Object?> get props => [
        id,
        sender,
        receiver,
        senderType,
        receiverType,
        conversation,
        content,
        createdAt,
        updatedAt,
        v
      ];
}
