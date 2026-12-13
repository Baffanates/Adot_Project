import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/core/params/params.dart';
import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/authentication/domain/repositories/authentication_repository.dart';
import 'package:dartz/dartz.dart';

class SignUpUseCase extends UseCase<void, SignUpParams> {
  final AuthenticationRepository authenticationRepository;

  SignUpUseCase({
    required this.authenticationRepository,
  });

  Future<Either<Failure, void>> call(
    SignUpParams params,
  ) async {
    return authenticationRepository.signUp(
      signUpParams: params,
    );
  }
}
