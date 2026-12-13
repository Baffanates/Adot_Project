import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_entity.dart';
import 'package:adot_mobile/features/chat/domain/entities/chat_response.dart';
import 'package:adot_mobile/features/chat/domain/usecase/chat_usecase.dart';
import 'package:adot_mobile/features/chat/presentation/bloc/chat_bloc/chat_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'chat_bloc_test.mocks.dart';

@GenerateNiceMocks([MockSpec<ChatUsecase>()])
void main() {
  late MockChatUsecase mockChatUsecase;
  late ChatBloc chatBloc;

  setUp(() {
    mockChatUsecase = MockChatUsecase();
    chatBloc = ChatBloc(chatUsecase: mockChatUsecase);
  });

  group('chat bloc tests', () {
    test('initital state should be chat initial state ', () {
      expect(chatBloc.state, ChatInitial());
    });
    blocTest('should return loading and success state ',
        build: () {
          when(mockChatUsecase(any))
              .thenAnswer((realInvocation) async => Right(ChatResponse()));
          return chatBloc;
        },
        act: (bloc) => bloc.add(SendChatEvent(
            chatBody: ChatBody(chatHistory: [], userQuestion: ''))),
        expect: () => [
              SendChatState(status: ChatStatus.loading),
              SendChatState(
                  status: ChatStatus.loaded, chatResponse: ChatResponse())
            ]);

    blocTest('should return loading and failed state ',
        build: () {
          when(mockChatUsecase(any))
              .thenAnswer((realInvocation) async => Left(ServerFailure()));
          return chatBloc;
        },
        act: (bloc) => bloc.add(SendChatEvent(
            chatBody: ChatBody(chatHistory: [], userQuestion: ''))),
        expect: () => [
              SendChatState(status: ChatStatus.loading),
              SendChatState(status: ChatStatus.error)
            ]);
  });
}
