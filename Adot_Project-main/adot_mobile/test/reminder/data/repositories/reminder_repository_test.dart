import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_local_data_source.dart';
import 'package:adot_mobile/features/reminder/data/data_source/reminder_remote_data_source.dart';
import 'package:adot_mobile/features/reminder/data/model/appointment_model.dart';
import 'package:adot_mobile/features/reminder/data/model/medication_model.dart';
import 'package:adot_mobile/features/reminder/data/repository/reminder_repository_impl.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/repository/reminder_repository.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_appointment_use_case.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/add_medication_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'reminder_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<ReminderRemoteDataSourceImpl>(),
  MockSpec<ReminderLocalDataSourceImpl>(),
  MockSpec<NetworkInfoImpl>()
])
void main() {
  late ReminderRepository appointmentRepository;
  late MockReminderRemoteDataSourceImpl mockDataSource;
  late MockReminderLocalDataSourceImpl mockLocalDataSource;
  late MockNetworkInfoImpl mockNetworkInfo;

  setUp(() {
    mockDataSource = MockReminderRemoteDataSourceImpl();
    mockLocalDataSource = MockReminderLocalDataSourceImpl();
    mockNetworkInfo = MockNetworkInfoImpl();
    appointmentRepository = ReminderRepositoryImpl(
      dataSource: mockDataSource,
      localDataSource: mockLocalDataSource,
      networkInfo: mockNetworkInfo,
    );
  });

  group('createAppointment', () {
    final params = AppointmentParams(
      title: 'title',
      description: 'description',
      date: DateTime.now(),
      time: DateTime.now(),
      frequency: AppointmentFrequency.every2Days,
      reminder: AppointmentReminder.hour1,
      checklist: [],
    );
    test('createAppointment succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.createAppointment(params))
          .thenAnswer((_) async => null);
      final result = await appointmentRepository.createAppointment(params);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.createAppointment(params)).called(1);
    });

    test('createAppointment throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.createAppointment(params)).thenThrow(Exception());
      final result = await appointmentRepository.createAppointment(params);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.createAppointment(params)).called(1);
    });
  });

  // edit appointment
  group('editAppointment', () {
    final params = AppointmentParams(
      title: 'title',
      description: 'description',
      date: DateTime.now(),
      time: DateTime.now(),
      frequency: AppointmentFrequency.every2Days,
      reminder: AppointmentReminder.hour1,
      checklist: [],
    );
    test('editAppointment succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.editAppointment(params))
          .thenAnswer((_) async => null);
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getAppointments()).thenAnswer((_) async => []);
      when(mockLocalDataSource.cacheAppointments([]))
          .thenAnswer((_) async => null);
      final result = await appointmentRepository.editAppointment(params);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.editAppointment(params)).called(1);
      verify(mockDataSource.getAppointments()).called(1);
      verify(mockLocalDataSource.cacheAppointments([])).called(1);
    });

    test('editAppointment throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.editAppointment(params)).thenThrow(Exception());
      final result = await appointmentRepository.editAppointment(params);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.editAppointment(params)).called(1);
    });
  });

  // delete appointment
  group('deleteAppointment', () {
    final id = 'id';
    test('deleteAppointment succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.deleteAppointment(id)).thenAnswer((_) async => null);
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getAppointments()).thenAnswer((_) async => []);
      when(mockLocalDataSource.cacheAppointments([]))
          .thenAnswer((_) async => null);
      final result = await appointmentRepository.deleteAppointment(id);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.deleteAppointment(id)).called(1);
      verify(mockDataSource.getAppointments()).called(1);
      verify(mockLocalDataSource.cacheAppointments([])).called(1);
    });

    test('deleteAppointment throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.deleteAppointment(id)).thenThrow(Exception());
      final result = await appointmentRepository.deleteAppointment(id);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.deleteAppointment(id)).called(1);
    });
  });

  // get appointments
  group('getAppointments', () {
    final appointmentsFromRemote = <AppointmentModel>[];
    final appointmentsFromLocal = <AppointmentModel>[];

    test(
        'getAppointments returns appointments from remote data source when network is connected',
        () async {
      // Arrange

      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getAppointments())
          .thenAnswer((_) async => appointmentsFromRemote);
      when(mockLocalDataSource.cacheAppointments(appointmentsFromRemote))
          .thenAnswer((_) async => null);

      // Act
      final result = await appointmentRepository.getAppointments();

      // Assert
      expect(result, Right(appointmentsFromRemote));
    });

    test(
        'getAppointments returns appointments from local data source when network is not connected',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      when(mockLocalDataSource.getAppointments())
          .thenAnswer((_) async => appointmentsFromLocal);

      // Act
      final result = await appointmentRepository.getAppointments();

      // Assert
      expect(result, Right(appointmentsFromLocal));
      verify(mockNetworkInfo.isConnected).called(1);
      verify(mockLocalDataSource.getAppointments()).called(1);
      verifyZeroInteractions(
          mockDataSource); // No interaction with remote data source
    });

    test('getAppointments returns ServerFailure when an exception occurs',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getAppointments()).thenThrow(Exception());

      // Act
      final result = await appointmentRepository.getAppointments();

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockNetworkInfo.isConnected).called(1);
      verify(mockDataSource.getAppointments()).called(1);
      verifyZeroInteractions(
          mockLocalDataSource); // No interaction with local data source
    });
  });

  // create medication
  group('createMedication', () {
     final params = MedicationParams(
        name: 'name',
        type: 'type',
        dosage: 'dosage',
        time: DateTime.now(),
        mealTime: 'mealTime',
        frequency: 'frequency',
        reminder: 'reminder',
        startDate: DateTime.now(),
      );
    test('createMedication succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.createMedication(params)).thenAnswer((_) async => null);
      final result = await appointmentRepository.createMedication(params);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.createMedication(params)).called(1);
    });

    test('createMedication throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.createMedication(params)).thenThrow(Exception());
      final result = await appointmentRepository.createMedication(params);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.createMedication(params)).called(1);
    });
  });

  // edit medication
  group('editMedication', () {
    final params = MedicationParams(
        name: 'name',
        type: 'type',
        dosage: 'dosage',
        time: DateTime.now(),
        mealTime: 'mealTime',
        frequency: 'frequency',
        reminder: 'reminder',
        startDate: DateTime.now(),
      );
    test('editMedication succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.editMedication(params)).thenAnswer((_) async => null);
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getMedications()).thenAnswer((_) async => []);
      when(mockLocalDataSource.cacheMedication([])).thenAnswer((_) async => null);
      final result = await appointmentRepository.editMedication(params);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.editMedication(params)).called(1);
      verify(mockDataSource.getMedications()).called(1);
      verify(mockLocalDataSource.cacheMedication([])).called(1);
    });

    test('editMedication throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.editMedication(params)).thenThrow(Exception());
      final result = await appointmentRepository.editMedication(params);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.editMedication(params)).called(1);
    });
  });

  // delete medication
  group('deleteMedication', () {
    final id = 'id';
    test('deleteMedication succeeds', () async {
      // Arrange

      // Act
      when(mockDataSource.deleteMedication(id)).thenAnswer((_) async => null);
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getMedications()).thenAnswer((_) async => []);
      when(mockLocalDataSource.cacheMedication([])).thenAnswer((_) async => null);
      final result = await appointmentRepository.deleteMedication(id);

      // Assert
      expect(result, isA<Right>());
      verify(mockDataSource.deleteMedication(id)).called(1);
      verify(mockDataSource.getMedications()).called(1);
      verify(mockLocalDataSource.cacheMedication([])).called(1);
    });

    test('deleteMedication throws ServerFailure', () async {
      // Arrange

      // Act
      when(mockDataSource.deleteMedication(id)).thenThrow(Exception());
      final result = await appointmentRepository.deleteMedication(id);

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockDataSource.deleteMedication(id)).called(1);
    });
  });

  // get medications
  group('getMedications', () {
    final medicationsFromRemote = <MedicationModel>[];
    final medicationsFromLocal = <MedicationModel>[];

    test(
        'getMedications returns medications from remote data source when network is connected',
        () async {
      // Arrange

      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getMedications())
          .thenAnswer((_) async => medicationsFromRemote);
      when(mockLocalDataSource.cacheMedication(medicationsFromRemote))
          .thenAnswer((_) async => null);

      // Act
      final result = await appointmentRepository.getMedications();

      // Assert
      expect(result, Right(medicationsFromRemote));
    });

    test(
        'getMedications returns medications from local data source when network is not connected',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => false);
      when(mockLocalDataSource.getMedications())
          .thenAnswer((_) async => medicationsFromLocal);

      // Act
      final result = await appointmentRepository.getMedications();

      // Assert
      expect(result, Right(medicationsFromLocal));
      verify(mockNetworkInfo.isConnected).called(1);
      verify(mockLocalDataSource.getMedications()).called(1);
      verifyZeroInteractions(
          mockDataSource); // No interaction with remote data source
    });

    test('getMedications returns ServerFailure when an exception occurs',
        () async {
      // Arrange
      when(mockNetworkInfo.isConnected).thenAnswer((_) async => true);
      when(mockDataSource.getMedications()).thenThrow(Exception());

      // Act
      final result = await appointmentRepository.getMedications();

      // Assert
      expect(result, Left(ServerFailure()));
      verify(mockNetworkInfo.isConnected).called(1);
      verify(mockDataSource.getMedications()).called(1);
      verifyZeroInteractions(
          mockLocalDataSource); // No interaction with local data source
    });
  });
}
