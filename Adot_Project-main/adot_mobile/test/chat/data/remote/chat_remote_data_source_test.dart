import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/chat/data/data_source/remote_data_source.dart';
import 'package:adot_mobile/features/chat/data/model/chat_response_model.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'chat_remote_data_source_test.mocks.dart';

@GenerateNiceMocks([MockSpec<http.Client>()])
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late MockClient client;
  late ChatRemoteDataSourceImplementation chatRemoteDataSource;
  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();
  setUp(() {
    client = MockClient();
    chatRemoteDataSource = ChatRemoteDataSourceImplementation(client: client);
  });
  group('get chat api', () {
    test('should return success', () async {
      when(client.post(Uri.parse(postChatUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((realInvocation) async => http.Response('''{
"statusCode": "200",
"message": "chat found found",
"data":{
        "chatHistoryObj":[]
      }}''', 200));
      final result = await chatRemoteDataSource
          .getAiChat(userQestion: '', chatHistoryObj: []);
      expect(result, isA<ChatResponseModel>());
    });

    test('should return failure', () async {
      when(client.post(Uri.parse(postChatUrl),
              headers: anyNamed('headers'), body: anyNamed('body')))
          .thenAnswer((realInvocation) async => http.Response('''{
                    "statusCode": "400",
                    "message": "Bad request"
                }''', 400));

      expect(
          () async => chatRemoteDataSource
              .getAiChat(userQestion: '', chatHistoryObj: []),
          throwsA(isA<Exception>()));
    });
  });
}
