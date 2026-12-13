import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/shimmers/general_page_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/edit_patient_info/edit_patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patient_note/get_patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/Additional_information_modal.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/info_column_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class GeneralPatientInformation extends StatefulWidget {
  String patientId;
  GeneralPatientInformation({required this.patientId, super.key});

  @override
  State<GeneralPatientInformation> createState() =>
      _GeneralPatientInformationState();
}

class _GeneralPatientInformationState extends State<GeneralPatientInformation> {
  @override
  void initState() {
    super.initState();
    context
        .read<GetPatientNoteBloc>()
        .add(GetPatientNoteEventImplemented(patientId: widget.patientId));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<EditPatientInfoBloc, EditPatientInfoState>(
      listener: (context, state) {
        if (state is EditPatientInfoError) {
          Fluttertoast.showToast(
              msg: state.errorMessage,
              toastLength: Toast.LENGTH_SHORT,
              gravity: ToastGravity.TOP,
              timeInSecForIosWeb: 1,
              backgroundColor: ThemeColors.primary,
              textColor: Colors.white,
              fontSize: 16.0);
        }
        if (state is EditPatientInfoSuccess) {
          final editedInfo = state.editPatientInfoParam;
          print(editedInfo.hiv);
          PatientInfoBloc patientInfoBloc =
              BlocProvider.of<PatientInfoBloc>(context);
          if (patientInfoBloc.state is PatientInfoSuccess) {
            final patientInfo =
                (patientInfoBloc.state as PatientInfoSuccess).patientEntity;
            patientInfo.abortion = editedInfo.abortion;
            patientInfo.hiv = editedInfo.hiv;
            patientInfo.pelvimetry = editedInfo.pelvimetry;
            patientInfo.vdrl = editedInfo.vdrl;
            patientInfo.hbsag = editedInfo.hbsag;
            patientInfo.cs = editedInfo.cs;
            patientInfo.numberOfAbortion = editedInfo.numberOfAbortion;
            patientInfo.svd = editedInfo.svd;

            setState(() {});
          }

          Navigator.of(context).pop();
        }
      },
      child: RefreshIndicator(
        onRefresh: () async {
          context
              .read<GetPatientNoteBloc>()
              .add(GetPatientNoteEventImplemented(patientId: widget.patientId));
          context
              .read<PatientInfoBloc>()
              .add(GetPatientInfoEvent(patientId: widget.patientId));
        },
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: BlocBuilder<PatientInfoBloc, PatientInfoState>(
            builder: (context, state) {
              if (state is PatientInfoLoading) {
                return GeneralPageShimmer();
              }

              if (state is PatientInfoError) {
                return Center(
                  child: LoadingError(
                    txt: state.errorMessage,
                    height: MediaQuery.of(context).size.height * .3,
                    width: MediaQuery.of(context).size.width * .6,
                  ),
                );
              }
              if (state is PatientInfoSuccess) {
                final patientInfo = state.patientEntity;

                return Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'General',
                      style: CustomTextStyle.titleBlack,
                    ),
                    SizedBox(height: 10),
                    Wrap(
                      spacing: 30,
                      runSpacing: 30,
                      children: [
                        InfoColumnWidget(
                            title: 'Age',
                            value: patientInfo.dateOfBirth != null
                                ? '${DateTime.now().year - patientInfo.dateOfBirth!.year}'
                                : "N/A"),
                        InfoColumnWidget(
                            title: 'Due Date',
                            value: patientInfo.lastManstrialCycle != null
                                ? DateFormat.yMMMd()
                                    .format(patientInfo.lastManstrialCycle!)
                                : "N/A"),
                        InfoColumnWidget(title: 'Week', value: '24'),
                        InfoColumnWidget(
                            title: 'Blood Type',
                            value: patientInfo.bloodType != null
                                ? patientInfo.bloodType!
                                : 'N/A'),
                        InfoColumnWidget(
                            title: 'Last Menustration Date',
                            value: patientInfo.lastManstrialCycle == null
                                ? 'N/A'
                                : DateFormat.yMMMd()
                                    .format(patientInfo.lastManstrialCycle!)),
                        (patientInfo.isHypertensive != null &&
                                    patientInfo.isHypertensive != false) ||
                                (patientInfo.isDiabetic != null &&
                                    patientInfo.isDiabetic != false) ||
                                (patientInfo.isHypotensive != null &&
                                    patientInfo.isHypotensive != false)
                            ? InfoColumnWidget(
                                title: 'Medical Conditions',
                                value:
                                    '${patientInfo.isHypertensive! ? 'Hypertensive, ' : ''}${patientInfo.isDiabetic! ? 'Diabetes, ' : ''}${patientInfo.isHypotensive! ? 'Hypotensive' : ''}')
                            : Container()
                      ],
                    ),
                    SizedBox(
                      height: 30,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'Additional Information',
                          style: CustomTextStyle.titleBlack,
                        ),
                        TextButton(
                            onPressed: () {
                              showModalBottomSheet(
                                  // isDismissible: false,

                                  isScrollControlled: true,
                                  showDragHandle: true,
                                  enableDrag: true,
                                  context: context,
                                  backgroundColor: Colors.white,
                                  elevation: 0,
                                  useSafeArea: true,
                                  builder: (context) {
                                    return AdditionalInformationModal(
                                      patientEntity: patientInfo,
                                    );
                                  });
                            },
                            child: Text(
                              'Edit',
                              style: CustomTextStyle.bodyPrimary,
                            ))
                      ],
                    ),
                    SizedBox(
                      height: 20,
                    ),
                    Wrap(
                      spacing: 30,
                      runSpacing: 30,
                      children: [
                        InfoColumnWidget(
                            title: 'HIV',
                            value: getReactivity(patientInfo.hiv)),
                        InfoColumnWidget(
                            title: 'VDRL',
                            value: getReactivity(patientInfo.vdrl)),
                        InfoColumnWidget(
                            title: 'HBSAG',
                            value: getReactivity(patientInfo.hbsag)),
                        InfoColumnWidget(
                            title: 'Pelvimetry',
                            value: getReactivity(patientInfo.pelvimetry)),
                        InfoColumnWidget(
                            title: 'Past Pregnancy',
                            value:
                                'SVD: ${patientInfo.svd == null ? 'N/A' : patientInfo.svd}     C/S: ${patientInfo.cs == null ? 'N/A' : patientInfo.svd}'),
                        InfoColumnWidget(
                            title: 'Abortion',
                            value: getYesOrNo(patientInfo.abortion)),
                        InfoColumnWidget(
                            title: 'Number of abortions',
                            value: patientInfo.numberOfAbortion == null
                                ? 'N/A'
                                : patientInfo.numberOfAbortion.toString()),
                      ],
                    ),
                    SizedBox(height: 30),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('Notes', style: CustomTextStyle.titleBlack),
                        GestureDetector(
                            onTap: () {
                              context.push(RouteNames.patientNotesRoute,
                                  extra: widget.patientId);
                            },
                            child: Text('See All',
                                style: CustomTextStyle.bodyPrimary))
                      ],
                    ),
                    SizedBox(height: 10),
                    BlocBuilder<GetPatientNoteBloc, GetPatientNoteState>(
                      builder: (context, state) {
                        if (state is GetPatientNoteSuccess) {
                          if (state.patientNoteList.isEmpty) {
                            return Container();
                          }
                          final note = state.patientNoteList[
                              state.patientNoteList.length - 1];
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(note.title,
                                  style: CustomTextStyle.titleBlack2),
                              SizedBox(
                                height: 5,
                              ),
                              Text(
                                note.note,
                                style: CustomTextStyle.bodyGray,
                              ),
                            ],
                          );
                        }
                        return Container();
                      },
                    )
                  ],
                );
              }
              return Container();
            },
          ),
        ),
      ),
    );
  }

  String getReactivity(bool? value) {
    if (value == null) {
      return 'N/A';
    } else if (value) {
      return 'Reactive';
    } else {
      return 'Non-Reactive';
    }
  }

  String getYesOrNo(bool? value) {
    if (value == null) {
      return 'N/A';
    } else if (value) {
      return 'Yes';
    } else {
      return 'No';
    }
  }
}
