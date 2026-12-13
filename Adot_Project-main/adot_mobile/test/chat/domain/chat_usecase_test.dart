import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat/data/repository/chat_repository_imp.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:adot_mobile/features/chat/domain/usecase/chat_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'chat_usecase_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ChatRepositoryImplementation>()])
void main() {
  late MockChatRepositoryImplementation mockChatRepositoryImplementation;
  late ChatUsecase chatUsecase;
  setUp(() {
    mockChatRepositoryImplementation = MockChatRepositoryImplementation();
    chatUsecase = ChatUsecase(repository: mockChatRepositoryImplementation);
  });

  group('chat usecase', () {
    test('should return chat response', () async {
      when(mockChatRepositoryImplementation.getAiResponse(
              chatBody: anyNamed('chatBody')))
          .thenAnswer((realInvocation) async =>
              Right(ChatResponse(chatHistoryObj: [])));
      final result =
          await chatUsecase(ChatBody(chatHistory: [], userQuestion: ''));
      expect(result, isA<Right>());
    });

    test('should return exception', () async {
      when(mockChatRepositoryImplementation.getAiResponse(
              chatBody: anyNamed('chatBody')))
          .thenAnswer((realInvocation) async => Left(ServerFailure()));
      final result =
          await chatUsecase(ChatBody(chatHistory: [], userQuestion: ''));
      expect(result, isA<Left>());
    });
  });
}
