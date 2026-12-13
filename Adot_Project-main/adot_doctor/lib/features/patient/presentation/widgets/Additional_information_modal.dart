import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/edit_patient_info_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/edit_patient_info/edit_patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/additional_info_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AdditionalInformationModal extends StatefulWidget {
  PatientEntity patientEntity;

  AdditionalInformationModal({required this.patientEntity, super.key});

  @override
  State<AdditionalInformationModal> createState() =>
      _AdditionalInformationModalState();
}

class _AdditionalInformationModalState
    extends State<AdditionalInformationModal> {
  EditPatientInfoParam param = EditPatientInfoParam();
  @override
  void initState() {
    print(widget.patientEntity.id);

    param.abortion = widget.patientEntity.abortion;
    param.cs = widget.patientEntity.cs;
    param.hiv = widget.patientEntity.hiv;
    param.numberOfAbortion = widget.patientEntity.numberOfAbortion;
    param.pelvimetry = widget.patientEntity.pelvimetry;
    param.svd = widget.patientEntity.svd;
    param.vdrl = widget.patientEntity.vdrl;
    param.hbsag = widget.patientEntity.hbsag;
    param.patientId = widget.patientEntity.id;

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<String> itemsReactive = ['Select', 'Reactive', 'Non-reactive'];

    List<String> itemYes = ['Select', 'Yes', 'No'];
    List<String> itemNumber = ["Select", "1", "2", "3", "4", "5"];

    String getReactivity(bool? value) {
      if (value == null) {
        return 'Select';
      } else if (value) {
        return 'Reactive';
      } else {
        return 'Non-reactive';
      }
    }

    bool? getReactivityBool(String value) {
      if (value == 'Reactive') {
        return true;
      } else if (value == 'Non-reactive') {
        return false;
      } else {
        return null;
      }
    }

    bool? getYesOrNoBool(String value) {
      if (value == 'Yes') {
        return true;
      } else if (value == 'No') {
        return false;
      } else {
        return null;
      }
    }

    int? getNumberInt(String value) {
      if (value == 'Select') {
        return null;
      }
      return int.parse(value);
    }

    String getYesOrNo(bool? value) {
      if (value == null) {
        return 'Select';
      } else if (value) {
        return 'Yes';
      } else {
        return 'No';
      }
    }

    String getNumber(int? value) {
      if (value == null) {
        return 'Select';
      } else {
        return value.toString();
      }
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Additional Information',
              style: CustomTextStyle.titleBlack,
            ),
            SizedBox(
              height: 16,
            ),
            Wrap(
              alignment: WrapAlignment.spaceBetween,
              spacing: 20,
              runSpacing: 16,
              children: [
                AdditionalInfoDropdown(
                  title: 'HIV',
                  items: itemsReactive,
                  dropdownValue: getReactivity(param.hiv),
                  onChanged: (value) {
                    print(value);
                    param.hiv = getReactivityBool(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'VDLR',
                  items: itemsReactive,
                  dropdownValue: getReactivity(param.vdrl),
                  onChanged: (value) {
                    param.vdrl = getReactivityBool(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'HBSAG',
                  items: itemsReactive,
                  dropdownValue: getReactivity(param.hbsag),
                  onChanged: (value) {
                    param.hbsag = getReactivityBool(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'Pelvimetry',
                  items: itemYes,
                  dropdownValue: getYesOrNo(param.pelvimetry),
                  onChanged: (value) {
                    param.pelvimetry = getYesOrNoBool(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'Abortions',
                  items: itemYes,
                  dropdownValue: getYesOrNo(param.abortion),
                  onChanged: (value) {
                    param.abortion = getYesOrNoBool(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'Number of abortions',
                  items: itemNumber,
                  dropdownValue: getNumber(param.numberOfAbortion),
                  onChanged: (value) {
                    param.numberOfAbortion = getNumberInt(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'SVD',
                  items: itemNumber,
                  dropdownValue: getNumber(param.svd),
                  onChanged: (value) {
                    param.svd = getNumberInt(value);
                  },
                ),
                AdditionalInfoDropdown(
                  title: 'CS',
                  items: itemNumber,
                  dropdownValue: getNumber(param.cs),
                  onChanged: (value) {
                    param.cs = getNumberInt(value);
                  },
                )
              ],
            ),
            SizedBox(
              height: 16,
            ),
            BlocBuilder<EditPatientInfoBloc, EditPatientInfoState>(
              builder: (context, state) {
                if (state is EditPatientInfoLoading) {
                  return SubmitButton(
                      onpressed: () {}, child: CircularProgressIndicator());
                }
                return SubmitButton(
                    onpressed: () {
                      context
                          .read<EditPatientInfoBloc>()
                          .add(EditPatientInfoEventImplemented(param));
                    },
                    child: Text('Save', style: CustomTextStyle.nextStyle));
              },
            )
          ],
        ),
      ),
    );
  }
}
