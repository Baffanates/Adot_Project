import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'send_message_event.dart';
part 'send_message_state.dart';

class SendMessageBloc extends Bloc<SendMessageEvent, SendMessageState> {
  SendMessageUsecase sendMessageUsecase;
  SendMessageBloc(this.sendMessageUsecase) : super(SendMessageInitial()) {
    on<SendMessageEventImpl>(sendMessageeventImpl);
  }

  void sendMessageeventImpl(
      SendMessageEventImpl event, Emitter<SendMessageState> emit) async {
    emit(SendMessageLoading());
    final result = await sendMessageUsecase.call(event.params);
    result.fold((l) => emit(SendMessageError(l.errorMessage)),
        (r) => emit(SendMessageSuccess()));
  }
}
