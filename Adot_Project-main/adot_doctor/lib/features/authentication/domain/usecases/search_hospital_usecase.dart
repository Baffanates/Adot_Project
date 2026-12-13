import 'package:adot_doctor/core/error/failure.dart';
import 'package:adot_doctor/core/usecase/usecase.dart';
import 'package:adot_doctor/features/authentication/domain/entities/hospital_entity.dart';
import 'package:adot_doctor/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class SearchHospitalUsecase extends UseCase<void, SearchHospitalParams> {
  final AuthenticationRepository repository;

  SearchHospitalUsecase(this.repository);

  @override
  Future<Either<Failure, List<HospitalEntity>>> call(
      SearchHospitalParams params) async {
    return await repository.searchHospitals(query: params.query);
  }
}

class SearchHospitalParams {
  final String query;

  SearchHospitalParams({
    required this.query
  });
}
