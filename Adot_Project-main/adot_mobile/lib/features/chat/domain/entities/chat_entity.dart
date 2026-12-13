import 'package:equatable/equatable.dart';

class ChatBody extends Equatable {
  final String userQuestion;
  final List<dynamic> chatHistory;

  const ChatBody({
    required this.userQuestion,
    required this.chatHistory,
  });

  @override
  List<Object?> get props => [
        userQuestion,
        chatHistory,
      ];
}
