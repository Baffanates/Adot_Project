part of 'setting_bloc.dart';

@immutable
sealed class SettingEvent {}

final class GetSettingEvent extends SettingEvent {}

final class UpdateSettingEvent extends SettingEvent {
  UserParams user;
  UpdateSettingEvent(this.user);
}
