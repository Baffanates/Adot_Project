part of 'get_allkicks_bloc.dart';

@immutable
abstract class GetAllkicksEvent {}

class GetAllKicksListEvent extends GetAllkicksEvent {
  GetKickListParam getKickListParam;
  GetAllKicksListEvent(this.getKickListParam);
}
