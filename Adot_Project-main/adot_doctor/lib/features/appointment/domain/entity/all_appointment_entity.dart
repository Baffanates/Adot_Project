import 'package:adot_doctor/features/appointment/domain/entity/appointment_entity.dart';

class AllAppointmentEntity {
  List<AppointmentEntity> appointmentEntities;
  int count;

  AllAppointmentEntity({required this.appointmentEntities, required this.count});
}
