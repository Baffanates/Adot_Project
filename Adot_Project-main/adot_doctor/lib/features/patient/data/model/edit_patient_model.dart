import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';

class EditPatientInfoModel extends EditPatientInfoParam {
  EditPatientInfoModel({
    super.hiv,
    super.hbsag,
    super.pelvimetry,
    super.vdrl,
    super.abortion,
    super.numberOfAbortion,
    super.cs,
    super.svd,
  });

  factory EditPatientInfoModel.fromJson(Map<String, dynamic> json) =>
      EditPatientInfoModel(
        hiv: json["HIV"],
        hbsag: json["HBSAG"],
        pelvimetry: json["Pelvimetry"],
        vdrl: json["VDRL"],
        abortion: json["abortion"],
        numberOfAbortion: json["numberOfAbortion"],
        cs: json["CS"],
        svd: json["SVD"],
      );

  Map<String, dynamic> toJson() => {
        "HIV": hiv,
        "HBSAG": hbsag,
        "Pelvimetry": pelvimetry,
        "VDRL": vdrl,
        "abortion": abortion,
        "numberOfAbortion": numberOfAbortion,
        "CS": cs,
        "SVD": svd,
      };
}
