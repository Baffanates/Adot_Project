import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/doctor_request/data/data_source/doctor_request_remote_data_source.dart';
import 'package:adot_mobile/features/doctor_request/data/model/doctor_model.dart';
import 'package:adot_mobile/features/doctor_request/domain/repository/doctor_request_repository.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:adot_mobile/features/quiz/data/data_source/quiz_remote_data_source.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_category_model.dart';
import 'package:adot_mobile/features/quiz/data/model/quiz_model.dart';
import 'package:adot_mobile/features/quiz/domain/repository/quiz_repository.dart';
import 'package:adot_mobile/features/quiz/domain/usecase/get_quiz_usecase.dart';
import 'package:dartz/dartz.dart';

class DoctorRequestRepositoryImpl implements DoctorRequestRepository {
  DoctorRequestRemoteDataSource doctorRequestRemoteDataSource;

  DoctorRequestRepositoryImpl({
    required this.doctorRequestRemoteDataSource,
  });
 
  @override
  Future<Either<Failure, DoctorModel>> getDoctor() async {
    try {
      final response = await doctorRequestRemoteDataSource.getDoctor();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, List<DoctorModel>>> getMyDoctors() async {
    try {
      final response = await doctorRequestRemoteDataSource.getMyDoctors();
      return Right(response);
    } catch (e) {
      return Left(ServerFailure());
    }
  }

  @override
  Future<Either<Failure, void>> updateStatus(UpdateStatusParams params) async {
    try {
      final response = await doctorRequestRemoteDataSource.updateStatus(params);
      return Right(response);
    } catch (e) {
      return Left(ServerFailure());
    }
  }
}
