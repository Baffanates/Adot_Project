import 'package:adot_mobile/features/chat/data/data_source/remote_data_source.dart';
import 'package:adot_mobile/features/chat/data/repository/chat_repository_imp.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'chat_repository_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ChatRemoteDataSourceImplementation>()])
void main() {
  late MockChatRemoteDataSourceImplementation mockChatRemoteDataSource;
  late ChatRepositoryImplementation chatReposistory;

  setUp(() => {
        mockChatRemoteDataSource = MockChatRemoteDataSourceImplementation(),
        chatReposistory = ChatRepositoryImplementation(
          chatDataSource: mockChatRemoteDataSource,
        )
      });
  group('ChatRepositoryImplementation tests', () {
    test('getChatHistory', () async {
      when(mockChatRemoteDataSource.getAiChat(
              userQestion: anyNamed('userQestion'),
              chatHistoryObj: anyNamed('chatHistoryObj')))
          .thenAnswer((realInvocation) async => ChatResponse());
      final result = await chatReposistory.getAiResponse(
          chatBody: ChatBody(userQuestion: '', chatHistory: []));
      expect(result.isRight(), true);
    });

    test('throw exception', () async {
      when(mockChatRemoteDataSource.getAiChat(
              userQestion: anyNamed('userQestion'),
              chatHistoryObj: anyNamed('chatHistoryObj')))
          .thenAnswer((realInvocation) async => throw Exception());
      final result = await chatReposistory.getAiResponse(
          chatBody: ChatBody(userQuestion: '', chatHistory: []));
      expect(result.isLeft(), true);
    });
  });
}
