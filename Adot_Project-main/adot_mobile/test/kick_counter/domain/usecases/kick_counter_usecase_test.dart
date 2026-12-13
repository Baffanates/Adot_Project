import 'package:adot_mobile/features/kick_counter/data/model/kick_model.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/domain/repository/kick_counter_repository.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/add_kick_usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/delete_kick_usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_mobile/features/kick_counter/domain/usecase/update_kick_usecase.dart';
import 'package:dartz/dartz.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:adot_mobile/core/error/failure.dart';

import 'kick_counter_usecase_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<KickCounterRepository>(),
])
void main() {
  late MockKickCounterRepository kickCounterRepository;
  late AddKickUsecase addKickUsecase;
  late GetKickListUsecase getKickListUsecase;
  late UpdateKickUseCase updateKickUseCase;
  late DeleteKickUsecase deleteKickUsecase;

  setUpAll(() {
    kickCounterRepository = MockKickCounterRepository();
    addKickUsecase = AddKickUsecase(kickCounterRepository);
    getKickListUsecase = GetKickListUsecase(kickCounterRepository);
    updateKickUseCase = UpdateKickUseCase(kickCounterRepository);
    deleteKickUsecase = DeleteKickUsecase(kickCounterRepository);
  });
  group('add kick usecase', () {
    KickEntity testEntity = KickEntity(count: 10);
    final failure = ServerFailure();
    test('should add kick to the repository succesfully', () async {
      when(kickCounterRepository.addKick(entity: anyNamed('entity')))
          .thenAnswer((realInvocation) async => Right(testEntity));

      final response = await addKickUsecase(AddKickParam(kickCount: 10));
      expect(response.isRight(), true);
    });
    test('should return failure from kick counter repository', () async {
      when(kickCounterRepository.addKick(entity: anyNamed('entity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final response = await addKickUsecase(AddKickParam(kickCount: 10));
      expect(response.isLeft(), true);
    });
  });
  group('get kick usecase', () {
    List<KickEntity> kickList = [
      KickModel(id: 'id', count: 10, createdAt: DateTime.now())
    ];
    final failure = ServerFailure();
    test('should return list of kick from kick repository', () async {
      when(kickCounterRepository.getKickList())
          .thenAnswer((realInvocation) async => Right(kickList));
      final response = await getKickListUsecase(GetKickListParam());
      expect(response.isRight(), true);
    });
    test('should return failure from repository', () async {
      when(kickCounterRepository.getKickList())
          .thenAnswer((realInvocation) async => Left(failure));
      final response = await getKickListUsecase(GetKickListParam());
      expect(response.isLeft(), true);
    });
  });

  group('update kick usecase', () {
    KickEntity testEntity = KickEntity(count: 10);
    final failure = ServerFailure();
    test('should update kick to the repository succesfully', () async {
      when(kickCounterRepository.updateKick(entity: anyNamed('entity')))
          .thenAnswer((realInvocation) async => Right(testEntity));

      final response =
          await updateKickUseCase(UpdateKickParam(id: 'id', kickCount: 10));
      expect(response.isRight(), true);
    });
    test('should return failure from kick counter repository', () async {
      when(kickCounterRepository.updateKick(entity: anyNamed('entity')))
          .thenAnswer((realInvocation) async => Left(failure));
      final response =
          await updateKickUseCase(UpdateKickParam(id: 'id', kickCount: 10));
      expect(response.isLeft(), true);
    });
  });

  group('delete kick usecase', () {
    KickEntity testEntity = KickEntity(count: 10);
    final failure = ServerFailure();
    test('should delete kick to the repository succesfully', () async {
      when(kickCounterRepository.deleteKick(id: anyNamed('id')))
          .thenAnswer((realInvocation) async => Right(null));

      final response = await deleteKickUsecase(DeleteKickParam(id: 'id'));
      expect(response.isRight(), true);
    });
    test('should return failure from kick counter repository', () async {
      when(kickCounterRepository.deleteKick(id: anyNamed('id')))
          .thenAnswer((realInvocation) async => Left(failure));
      final response = await deleteKickUsecase(DeleteKickParam(id: 'id'));
      expect(response.isLeft(), true);
    });
  });
}
