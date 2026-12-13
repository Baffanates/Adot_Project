import 'package:adot_mobile/core/usecase/usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/get_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:meta/meta.dart';

part 'setting_event.dart';
part 'setting_state.dart';

class SettingBloc extends Bloc<SettingEvent, SettingState> {
  GetUserProfileUseCase getUserProfileUseCase;
  UpdateUserProfileUseCase updateUserProfileUseCase;
  SettingBloc(this.getUserProfileUseCase, this.updateUserProfileUseCase)
      : super(SettingInitial()) {
    on<GetSettingEvent>(_getUserProfile);
    on<UpdateSettingEvent>(_updateUserProfile);
  }

  void _getUserProfile(
      GetSettingEvent event, Emitter<SettingState> emit) async {
    emit(SettingLoading());

    final response = await getUserProfileUseCase(NoParams());

    response.fold(
      (l) => emit(SettingLoadingFailed(errorMessage: l.errorMessage)),
      (r) => emit(SettingLoaded(
        bloodType: r.bloodType,
        dueDate: r.dueDate,
        email: r.email,
        firstName: r.firstName,
        lastMenstrualCycle: r.lastMenstrualCycle,
        firstUltraSoundDate: r.firstUltraSoundDate,
        lastName: r.lastName,
        phoneNumber: r.phoneNumber,
        profileImage: r.profileImage,
        trimester: r.trimester,
        gestationalAge: r.gestationalAge,
        score: r.score,
      )),
    );
  }

  void _updateUserProfile(
      UpdateSettingEvent event, Emitter<SettingState> emit) async {
    final response = await updateUserProfileUseCase(event.user);
    response.fold(
      (l) => null,
      (r) {
        SettingLoaded s = state as SettingLoaded;
        SettingLoaded newState = s.copyWith(
            bloodType: r.bloodType,
            dueDate: r.dueDate,
            email: r.email,
            firstName: r.firstName,
            lastMenstrualCycle: r.lastMenstrualCycle,
            firstUltraSoundDate: r.firstUltraSoundDate,
            lastName: r.lastName,
            phoneNumber: r.phoneNumber,
            profileImage: r.profileImage as String,
            trimester: r.trimester,
            gestationalAge: r.gestationalAge,
            score: r.score);
        emit(newState);
      },
    );
  }
}
