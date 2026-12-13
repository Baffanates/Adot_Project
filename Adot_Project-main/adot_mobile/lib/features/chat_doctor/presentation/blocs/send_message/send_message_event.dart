part of 'send_message_bloc.dart';

@immutable
sealed class SendMessageEvent {}

class SendMessageEventImpl extends SendMessageEvent {
  SendMessageParams params;
  SendMessageEventImpl({required this.params});
}
