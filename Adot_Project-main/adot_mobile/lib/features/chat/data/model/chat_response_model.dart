import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';

class ChatResponseModel extends ChatResponse {
  ChatResponseModel({
    super.chatHistoryObj,
  });

  factory ChatResponseModel.fromJson(Map<String, dynamic> json) =>
      ChatResponseModel(
        chatHistoryObj: json["chatHistoryObj"] == null
            ? []
            : List<dynamic>.from(json["chatHistoryObj"]!.map((x) => x)),
      );

  Map<String, dynamic> toJson() => {
        "chatHistoryObj": chatHistoryObj == null
            ? []
            : List<dynamic>.from(chatHistoryObj!.map((x) => x)),
      };
}
