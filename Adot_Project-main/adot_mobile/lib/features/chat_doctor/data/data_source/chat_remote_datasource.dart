import 'dart:convert';

import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/error/exceptions.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/chat_doctor/data/model/chat_list_model.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:http/http.dart' as http;

abstract class DoctorChatRemoteDatasource {
  Future<ChatList> getChatHistory(int pageNumber);
  Future<void> sendMessage(SendMessageParams params);
}

class DoctorChatRemoteDatasourceImpl implements DoctorChatRemoteDatasource {
  http.Client client;
  DoctorChatRemoteDatasourceImpl({required this.client});
  String? get token => UserSimplePrefernce.getToken();
  String? get userId => UserSimplePrefernce.getUserId();

  @override
  Future<ChatList> getChatHistory(int pageNumber) async {
    print(getChatHistoryUrl);
    try {
      final response = await http.get(
        Uri.parse('${getChatHistoryUrl}?pageNumber=$pageNumber&limit=3'),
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
      // List<ChatList> chatHistory = [];
      // for (var element in result['data']) {
      //   print(element['_id']);
      //   chatHistory.add();
      // }
      return ChatListModel.fromJson(result['data']);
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

//   @override
//   Future<DoctorEntity> getDoctorDetail() async {
//     try {
//       final response = await http.get(
//         Uri.parse(getDoctorDetailUrl),
//         headers: {
//           'Content-Type': 'application/json',
//           'Authorization': 'Bearer $token'
//         },
//       );
//       print(response.body);
//       if (response.statusCode != 200) {
//         final responseJson = json.decode(response.body)['message'];
//         throw ServerException(errorMessage: responseJson);
//       }
//       final result = jsonDecode(response.body);

//       return DoctorEntityModel.fromJson(result['data'][0]);
//     } on ServerException catch (e) {
//       print(e.errorMessage);
//       throw ServerException(errorMessage: e.errorMessage);
//     } catch (e) {
//       print(e.toString());
//       throw Exception(e.toString());
//     }
//   }
}
