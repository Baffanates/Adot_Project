import 'package:equatable/equatable.dart';

class ChatList extends Equatable {
  final Id id;
  final List<Message> messages;

  ChatList({
    required this.id,
    required this.messages,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [id, messages];
}

class Id extends Equatable {
  final int year;
  final int month;
  final int day;

  Id({
    required this.year,
    required this.month,
    required this.day,
  });
  List<Object?> get props => [year, month, day];
}

class Message extends Equatable {
  final String? id;
  final String sender;
  final String receiver;
  final String senderType;
  final String receiverType;
  final String conversation;
  final String content;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final int? v;

  Message({
    this.id,
    required this.sender,
    required this.receiver,
    required this.senderType,
    required this.receiverType,
    required this.conversation,
    required this.content,
    this.createdAt,
    this.updatedAt,
    this.v,
  });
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
