import 'package:equatable/equatable.dart';

class PatientEntity extends Equatable {
  String? id;
  String? firstName;
  String? lastName;
  String? phoneNumber;
  int? trimester;
  bool? isDiabetic;
  bool? isHypotensive;
  bool? isHypertensive;
  DateTime? lastManstrialCycle;
  int? numofchildren;
  DateTime? dateOfBirth;
  int? gestationalAge;
  DateTime? firstUltrasoundDate;
  bool? hiv;
  bool? vdrl;
  bool? hbsag;
  bool? pelvimetry;
  String? additionalNote;
  String? bloodType;
  bool? abortion;
  int? numberOfAbortion;
  bool? requestStatus;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? svd;
  int? cs;
  int? v;
  int? weekofPregnancy;
  String? profilePicture;

  PatientEntity({
    this.id,
    this.firstName,
    this.lastName,
    this.phoneNumber,
    this.trimester,
    this.isDiabetic,
    this.isHypotensive,
    this.isHypertensive,
    this.lastManstrialCycle,
    this.numofchildren,
    this.dateOfBirth,
    this.gestationalAge,
    this.firstUltrasoundDate,
    this.hiv,
    this.vdrl,
    this.hbsag,
    this.pelvimetry,
    this.additionalNote,
    this.requestStatus,
    this.createdAt,
    this.updatedAt,
    this.bloodType,
    this.numberOfAbortion,
    this.abortion,
    this.svd,
    this.cs,
    this.v,
    this.weekofPregnancy,
    this.profilePicture,
  });

  @override
  // TODO: implement props
  List<Object?> get props => [
        id,
        firstName,
        lastName,
        phoneNumber,
        trimester,
        isDiabetic,
        isHypotensive,
        isHypertensive,
        lastManstrialCycle,
        numofchildren,
        dateOfBirth,
        gestationalAge,
        firstUltrasoundDate,
        hiv,
        vdrl,
        hbsag,
        pelvimetry,
        additionalNote,
        requestStatus,
        createdAt,
        updatedAt,
        bloodType,
        numberOfAbortion,
        abortion,
        svd,
        cs,
        v,
        weekofPregnancy,
      ];

      // dummy data
  static PatientEntity get dummyData => PatientEntity(
        id: '1',
        firstName: 'John',
        lastName: 'Doe',
        phoneNumber: '08012345678',
        trimester: 1,
        isDiabetic: false,
        isHypotensive: false,
        isHypertensive: false,
        lastManstrialCycle: DateTime.now(),
        numofchildren: 0,
        dateOfBirth: DateTime.now(),
        gestationalAge: 0,
        firstUltrasoundDate: DateTime.now(),
        hiv: false,
        vdrl: false,
        hbsag: false,
        pelvimetry: false,
        additionalNote: 'No additional note',
        requestStatus: false,
        createdAt: DateTime.now(),
        updatedAt: DateTime.now(),
        bloodType: 'O+',
        numberOfAbortion: 0,
        abortion: false,
        svd: 0,
        cs: 0,
        v: 0,
        weekofPregnancy: 0,
        profilePicture: '',
      );
}
