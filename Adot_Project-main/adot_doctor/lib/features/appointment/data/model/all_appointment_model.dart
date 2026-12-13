import 'package:adot_doctor/features/appointment/data/model/appointment_model.dart';
import 'package:adot_doctor/features/appointment/domain/entity/all_appointment_entity.dart';

class AllAppointmentModel extends AllAppointmentEntity {
  AllAppointmentModel(
      {required super.appointmentEntities, required super.count});

  factory AllAppointmentModel.fromJson(Map<String, dynamic> json) {
    return AllAppointmentModel(
      appointmentEntities: (json['formattedAppointments'] ?? json['appointments'])
          .map<AppointmentModel>((e) => AppointmentModel.fromJson(e))
          .toList(),
      count: json['count'],
    );
  }
}
