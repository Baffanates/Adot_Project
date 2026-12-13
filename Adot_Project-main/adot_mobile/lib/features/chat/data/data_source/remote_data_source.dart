import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/chat/data/model/chat_response_model.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:http/http.dart' as http;

abstract class ChatRemoteDataSource {
  Future<ChatResponse> getAiChat(
      {required String userQestion, required List<dynamic> chatHistoryObj});
}

class ChatRemoteDataSourceImplementation implements ChatRemoteDataSource {
  http.Client client;
  ChatRemoteDataSourceImplementation({required this.client});

  String? get token => UserSimplePrefernce.getToken();

  String? get userId => UserSimplePrefernce.getUserId();
  @override
  Future<ChatResponse> getAiChat(
      {required String userQestion, required List chatHistoryObj}) async {
    try {
      final response = await client.post(Uri.parse(postChatUrl),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: json.encode(
              {'userQuestion': userQestion, 'chatHistoryObj': chatHistoryObj}));

      if (response.statusCode != 200) {
        throw Exception();
      }

      final result = jsonDecode(response.body);

      final zz = ChatResponseModel.fromJson(result['data']);
      print(zz.chatHistoryObj);
      return zz;
    } catch (e) {
      print(e.toString());
      throw Exception();
    }
  }
}
