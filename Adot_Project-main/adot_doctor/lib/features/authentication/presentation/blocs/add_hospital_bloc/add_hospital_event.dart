part of 'add_hospital_bloc.dart';

@immutable
sealed class AddHospitalEvent {}

final class AddHospitalInitialEvent extends AddHospitalEvent {
  final AddHospitalParams params;
  AddHospitalInitialEvent({
    required this.params,
  });
}
