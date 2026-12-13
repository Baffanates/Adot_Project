import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_remote_data_source.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/meal_time.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/mockito.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../authentication/data/data_sources/authentication_remote_data_source_test.mocks.dart';

void main() {
  late ReminderRemoteDataSource reminderRemoteDataSource;
  late MockClient mockHttpClient;

  setUp(() {
    mockHttpClient = MockClient();
    reminderRemoteDataSource =
        ReminderRemoteDataSourceImpl(client: mockHttpClient);
  });

  SharedPreferences.setMockInitialValues({
    'token': 'token',
    "userId": "userId",
  });
  UserSimplePrefernce.init();

  group("Appointment", () {
    group('createAppointment', () {
      final fakeDate = DateTime(2024, 3, 26);
      final fakeTime = DateTime.now();
      final fakeFrequency = AppointmentFrequency.every2Days;
      final fakeReminder = AppointmentReminder.hour1;
      final fakeChecklist = <ChecklistItemEntity>[];
      const fakeTitle = 'title';
      const fakeDescription = 'description';

      final url = Uri.parse(addAppointmentUrl);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 200));

        final response =
            reminderRemoteDataSource.createAppointment(AppointmentParams(
          title: fakeTitle,
          description: fakeDescription,
          date: fakeDate,
          time: fakeTime,
          frequency: fakeFrequency,
          reminder: fakeReminder,
          checklist: fakeChecklist,
        ));

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.createAppointment(AppointmentParams(
            title: fakeTitle,
            description: fakeDescription,
            date: fakeDate,
            time: fakeTime,
            frequency: fakeFrequency,
            reminder: fakeReminder,
            checklist: fakeChecklist,
          )),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.createAppointment(AppointmentParams(
            title: fakeTitle,
            description: fakeDescription,
            date: fakeDate,
            time: fakeTime,
            frequency: fakeFrequency,
            reminder: fakeReminder,
            checklist: fakeChecklist,
          )),
          throwsException,
        );
      });
    });

    group('editAppointment', () {
      final fakeDate = DateTime(2024, 3, 26);
      final fakeTime = DateTime.now();
      final fakeFrequency = AppointmentFrequency.every2Days;
      final fakeReminder = AppointmentReminder.hour1;
      final fakeChecklist = <ChecklistItemEntity>[];
      const fakeTitle = 'title';
      const fakeDescription = 'description';
      const fakeId = 'id';

      final url = Uri.parse(editAppointmentUrl + fakeId);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 200));

        final response =
            reminderRemoteDataSource.editAppointment(AppointmentParams(
          title: fakeTitle,
          description: fakeDescription,
          date: fakeDate,
          time: fakeTime,
          frequency: fakeFrequency,
          reminder: fakeReminder,
          checklist: fakeChecklist,
          id: fakeId,
        ));

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.editAppointment(AppointmentParams(
            title: fakeTitle,
            description: fakeDescription,
            date: fakeDate,
            time: fakeTime,
            frequency: fakeFrequency,
            reminder: fakeReminder,
            checklist: fakeChecklist,
            id: fakeId,
          )),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.editAppointment(AppointmentParams(
            title: fakeTitle,
            description: fakeDescription,
            date: fakeDate,
            time: fakeTime,
            frequency: fakeFrequency,
            reminder: fakeReminder,
            checklist: fakeChecklist,
            id: fakeId,
          )),
          throwsException,
        );
      });
    });

    group('deleteAppointment', () {
      const fakeId = 'id';
      final url = Uri.parse(deleteAppointmentUrl + fakeId);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('', 200));

        final response = reminderRemoteDataSource.deleteAppointment(fakeId);

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.deleteAppointment(fakeId),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.deleteAppointment(fakeId),
          throwsException,
        );
      });
    });

    group('getAppointments', () {
      final url = Uri.parse(getAppointmentsUrl);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('{"data": []}', 200));

        final response = reminderRemoteDataSource.getAppointments();

        //Check for void
        expect(response, completion(isA<List<AppointmentModel>>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.getAppointments(),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.getAppointments(),
          throwsException,
        );
      });
    });
  });

  group('medication', () {
    // Create medication

    group('createMedication', () {
      final medicationParams = MedicationParams(
        name: 'name',
        type: 'type',
        dosage: 'dosage',
        time: DateTime.now(),
        mealTime: MealTime.afterMeal,
        frequency: MedicationFrequency.every12Hours,
        reminder: MedicationReminder.hour1,
        startDate: DateTime.now(),
      );

      final url = Uri.parse(addMedicationUrl);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 200));

        final response =
            reminderRemoteDataSource.createMedication(medicationParams);

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.createMedication(medicationParams),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.post(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.createMedication(medicationParams),
          throwsException,
        );
      });
    });

    // edit medication

    group('editMedication', () {
      final medicationParams = MedicationParams(
        id: 'id',
        name: 'name',
        type: 'type',
        dosage: 'dosage',
        time: DateTime.now(),
        mealTime: MealTime.afterMeal,
        frequency: MedicationFrequency.every12Hours,
        reminder: MedicationReminder.hour1,
        startDate: DateTime.now(),
      );

      final url = Uri.parse(editMedicationUrl + medicationParams.id!);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('', 200));

        final response =
            reminderRemoteDataSource.editMedication(medicationParams);

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.editMedication(medicationParams),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.put(url,
                headers: anyNamed('headers'), body: anyNamed('body')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.editMedication(medicationParams),
          throwsException,
        );
      });
    });

    // delete medication

    group('deleteMedication', () {
      const fakeId = 'id';
      final url = Uri.parse(deleteMedicationUrl + fakeId);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('', 200));

        final response = reminderRemoteDataSource.deleteMedication(fakeId);

        //Check for void
        expect(response, completion(isA<void>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.deleteMedication(fakeId),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.delete(url, headers: anyNamed('headers')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.deleteMedication(fakeId),
          throwsException,
        );
      });
    });

    // get medications

    group('getMedications', () {
      final url = Uri.parse(getMedicationsUrl);

      test('sends appointment data correctly to the server', () {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('{"data": []}', 200));

        final response = reminderRemoteDataSource.getMedications();

        //Check for void
        expect(response, completion(isA<List<MedicationModel>>()));
      });

      test('throws an exception when the server returns an error', () async {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenAnswer((_) async => http.Response('Error occurred', 500));

        expect(
          () => reminderRemoteDataSource.getMedications(),
          throwsException,
        );
      });

      test('throws an exception when the client throws an exception', () async {
        when(mockHttpClient.get(url, headers: anyNamed('headers')))
            .thenThrow(Exception());

        expect(
          () => reminderRemoteDataSource.getMedications(),
          throwsException,
        );
      });
    });
  });
}
