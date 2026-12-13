part of 'setting_bloc.dart';

@immutable
sealed class SettingState extends Equatable {}

final class SettingInitial extends SettingState {
  @override
  List<Object?> get props => [];
}

final class SettingLoading extends SettingState {
  @override
  List<Object?> get props => [];
}

final class SettingLoaded extends SettingState {
  String? firstName;
  String? lastName;
  String? phoneNumber;
  String? profileImage;
  DateTime? lastMenstrualCycle;
  DateTime? firstUltraSoundDate;
  int? trimester;
  int? gestationalAge;
  String? email;
  String? bloodType;
  DateTime? dueDate;
  int? score;

  SettingLoaded({
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.profileImage,
    this.lastMenstrualCycle,
    this.firstUltraSoundDate,
    this.trimester,
    this.gestationalAge,
    this.email,
    this.bloodType,
    this.dueDate,
    this.score,
  });

  SettingLoaded copyWith({
    String? firstName,
    String? lastName,
    String? phoneNumber,
    String? profileImage,
    DateTime? lastMenstrualCycle,
    DateTime? firstUltraSoundDate,
    int? trimester,
    int? gestationalAge,
    String? email,
    String? bloodType,
    DateTime? dueDate,
    int? score,
  }) {
    return SettingLoaded(
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        phoneNumber: phoneNumber ?? this.phoneNumber,
        profileImage: profileImage ?? this.profileImage,
        lastMenstrualCycle: lastMenstrualCycle ?? this.lastMenstrualCycle,
        firstUltraSoundDate: firstUltraSoundDate ?? this.firstUltraSoundDate,
        trimester: trimester ?? this.trimester,
        gestationalAge: gestationalAge ?? this.gestationalAge,
        email: email ?? this.email,
        bloodType: bloodType ?? this.bloodType,
        dueDate: dueDate ?? this.dueDate,
        score: score ?? this.score);
  }

  @override
  List<Object?> get props => [
        firstName,
        lastName,
        phoneNumber,
        profileImage,
        lastMenstrualCycle,
        firstUltraSoundDate,
        trimester,
        gestationalAge,
        email,
        bloodType,
        dueDate,
        score
      ];
}

final class SettingLoadingFailed extends SettingState {
  final String errorMessage;
  SettingLoadingFailed({
    required this.errorMessage,
  });

  @override
  List<Object?> get props => [];
}
