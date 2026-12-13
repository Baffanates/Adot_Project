import 'package:adot_doctor/core/shared_preference.dart';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'new_notification_event.dart';
part 'new_notification_state.dart';

class NewNotificationBloc
    extends Bloc<NewNotificationEvent, NewNotificationState> {
  NewNotificationBloc() : super(NewNotificationInitial()) {
    on<IncrementNotificationNumber>(_incrementNotificationNumber);
    on<ResetNotificationNumber>(_resetNotificationNumber);
    on<GetNotificationNumber>(_getNotificationNumber);
  }

  void _getNotificationNumber(
      GetNotificationNumber event, Emitter<NewNotificationState> emit) {
    emit(NewNotificationNumberState(
        UserSimplePrefernce.getNewNotificationNumber()));
  }

  void _incrementNotificationNumber(
      IncrementNotificationNumber event, Emitter<NewNotificationState> emit) {
    UserSimplePrefernce.setNewNotificationNumber(
        UserSimplePrefernce.getNewNotificationNumber() + 1);
    emit(NewNotificationNumberState(
        UserSimplePrefernce.getNewNotificationNumber()));
  }

  void _resetNotificationNumber(
      ResetNotificationNumber event, Emitter<NewNotificationState> emit) {
    UserSimplePrefernce.setNewNotificationNumber(0);
    emit(NewNotificationNumberState(
        UserSimplePrefernce.getNewNotificationNumber()));
  }
}
