import 'dart:async';

import 'package:adot_mobile/features/notifications/domain/entity/notification_entity.dart';
import 'package:adot_mobile/features/notifications/domain/usecase/delete_notification_usecase.dart';
import 'package:adot_mobile/features/notifications/domain/usecase/get_notification_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'notification_event.dart';
part 'notification_state.dart';

class NotificationBloc extends Bloc<NotificationEvent, NotificationState> {
  GetNotificationUsecase getNotificationUsecase;
  DeleteNotificationUsecase deleteNotificationUsecase;

  NotificationBloc(
      {required this.getNotificationUsecase,
      required this.deleteNotificationUsecase})
      : super(NotificationInitial()) {
    on<GetNotificationEvent>(getNotificationEvent);
    on<DeleteNotificationEvent>(deleteNotificationEvent);
  }

  FutureOr<void> getNotificationEvent(
      GetNotificationEvent event, Emitter<NotificationState> emit) async {
    emit(NotificationLoading());
    final result = await getNotificationUsecase(GetNotificationUsecaseParams());
    result.fold((l) => emit(NotificationError(l.toString())),
        (r) => emit(NotificationLoaded(r)));
  }

  FutureOr<void> deleteNotificationEvent(
      DeleteNotificationEvent event, Emitter<NotificationState> emit) async {
    await deleteNotificationUsecase(DeleteNotificationParams(event.id));
  }
}
