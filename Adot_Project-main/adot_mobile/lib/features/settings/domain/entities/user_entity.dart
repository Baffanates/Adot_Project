class UserEntity {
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
  UserEntity({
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
}
