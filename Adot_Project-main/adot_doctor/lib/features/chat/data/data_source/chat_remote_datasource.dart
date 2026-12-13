import 'dart:convert';

import 'package:adot_doctor/core/constants/constants.dart';
import 'package:adot_doctor/core/error/exceptions.dart';
import 'package:adot_doctor/core/shared_preference.dart';
import 'package:adot_doctor/features/chat/data/model/chat_list_model.dart';
import 'package:adot_doctor/features/chat/data/model/chat_user_model.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_list_entity.dart';
import 'package:adot_doctor/features/chat/domain/entities/chat_user_entity.dart';
import 'package:adot_doctor/features/chat/domain/usecases/send_message_usecase.dart';
import 'package:http/http.dart' as http;

abstract class ChatRemoteDatasource {
  Future<List<ChatUser>> getChatUsers();
  Future<List<ChatList>> getChatHistory(String conversationId, int pageNumber);
  Future<void> sendMessage(SendMessageParams params);
}

class ChatRemoteDatasourceImpl implements ChatRemoteDatasource {
  http.Client client;
  ChatRemoteDatasourceImpl({required this.client});
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();
  @override
  Future<List<ChatUser>> getChatUsers() async {
    try {
      final response = await http.get(
        Uri.parse(getChatUserUrl),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      // print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<ChatUser> chatUsers = [];
      for (var element in result['data']) {
        print(element);
        chatUsers.add(ChatUserModel.fromJson(element));
      }
      return chatUsers;
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception(e.toString());
    }
  }

  @override
  Future<List<ChatList>> getChatHistory(
      String coversationId, int pageNumber) async {
    print(getChatHistoryUrl + coversationId);
    try {
      final response = await http.get(
        Uri.parse(getChatHistoryUrl +
            coversationId +
            '?pageNumber=$pageNumber&limit=7'),
        headers: {
          'Content-Type': 'application/json',
          'Authorization': 'Bearer $token'
        },
      );
      print(response.body);
      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
      final result = jsonDecode(response.body);
      List<ChatList> chatHistory = [];
      for (var element in result['data']) {
        print(element['_id']);
        chatHistory.add(ChatListModel.fromJson(element));
      }
      return chatHistory;
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception(e.toString());
    }
  }

  @override
  Future<void> sendMessage(SendMessageParams params) async {
    try {
      final response = await http.post(
          Uri.parse('$sendMessageUrl${params.chatId}?p1=${params.recieverId}'),
          headers: {
            'Content-Type': 'application/json',
            'Authorization': 'Bearer $token'
          },
          body: jsonEncode({'content': params.content}));

      if (response.statusCode != 200) {
        final responseJson = json.decode(response.body)['message'];
        throw ServerException(errorMessage: responseJson);
      }
    } on ServerException catch (e) {
      print(e.errorMessage);
      throw ServerException(errorMessage: e.errorMessage);
    } catch (e) {
      print(e.toString());
      throw Exception(e.toString());
    }
  }
}
