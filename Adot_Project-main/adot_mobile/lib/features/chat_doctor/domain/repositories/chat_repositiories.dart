import 'package:adot_mobile/core/error/failure.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_list_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/chat_user_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/entities/doctor_entity.dart';
import 'package:adot_mobile/features/chat_doctor/domain/usecases/send_message_usecase.dart';
import 'package:dartz/dartz.dart';

abstract class DoctorChatRepository {
  Future<Either<Failure, ChatList>> getChatHistory(int pageNumber);
  Future<Either<Failure, void>> sendMessage(SendMessageParams sendParams);
  // Future<Either<Failure, DoctorEntity>> getDoctorDetail();
}
