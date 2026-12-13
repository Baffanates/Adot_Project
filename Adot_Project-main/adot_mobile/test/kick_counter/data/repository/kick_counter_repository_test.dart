import 'package:adot_mobile/core/network/network.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_local_datasource.dart';
import 'package:adot_mobile/features/kick_counter/data/data_source/kick_counter_remote_datasource.dart';
import 'package:adot_mobile/features/kick_counter/data/model/kick_model.dart';
import 'package:adot_mobile/features/kick_counter/data/repository/kick_counter_repository_implementation.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';

import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';

import 'kick_counter_repository_test.mocks.dart';

@GenerateNiceMocks([
  MockSpec<NetworkInfoImpl>(),
  MockSpec<KickCounterRemoteDataSourceImplementation>(),
  MockSpec<KickCounterLocalDataSourceImpl>()
])
void main() {
  late KickCounterRemoteDataSourceImplementation remoteData;
  late KickCounterLocalDataSourceImpl localData;
  late NetworkInfoImpl networkInfo;
  late KickCounterRepositoryImplementation kickRepository;
  setUpAll(() {
    remoteData = MockKickCounterRemoteDataSourceImplementation();

    networkInfo = MockNetworkInfoImpl();
    localData = MockKickCounterLocalDataSourceImpl();

    kickRepository =
        KickCounterRepositoryImplementation(remoteData, localData, networkInfo);
  });

  group('get kick repository', () {
    test('should get kick from server', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => true);
      when(remoteData.getKickListData()).thenAnswer((_) async =>
          [KickModel(id: 'id', count: 10, createdAt: DateTime.now())]);

      final response = await kickRepository.getKickList();
      expect(response.isRight(), true);
    });
    test('should get kick from local', () async {
      when(networkInfo.isConnected).thenAnswer((_) async => false);
      when(localData.getKickListData()).thenAnswer((_) async =>
          [KickModel(id: 'id', count: 10, createdAt: DateTime.now())]);
      final response = await kickRepository.getKickList();
      expect(response.isRight(), true);
    });
    test('should throw Exception', () async {
      when(networkInfo.isConnected).thenAnswer((realInvocation) async => true);
      when(remoteData.getKickListData()).thenThrow(Exception());
      final response = await kickRepository.getKickList();
      expect(response.isLeft(), true);
    });
  });
  group('post kick data', () {
    test('should post a kick', () async {
      when(remoteData.addKickData(
          entity: const KickEntity(
        count: 10,
      ))).thenAnswer((_) async =>
          KickModel(id: 'id', count: 10, createdAt: DateTime.now()));
      final response = await kickRepository.addKick(
          entity: const KickEntity(
        count: 10,
      ));
      expect(response.isRight(), true);
    });
    test('should throw Exception', () async {
      when(remoteData.addKickData(entity: const KickEntity(count: 10)))
          .thenThrow(Exception());
      final response =
          await kickRepository.addKick(entity: const KickEntity(count: 10));
      expect(response.isLeft(), true);
    });
  });
}
