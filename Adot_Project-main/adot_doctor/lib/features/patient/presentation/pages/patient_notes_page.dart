import 'dart:math';

import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/shimmers/shimmer_note.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/core/widgets/empty_list_watermark.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/addPateientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patient_note/get_patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_note/patient_note_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/single_note_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientNotesPage extends StatefulWidget {
  String patientId;
  PatientNotesPage({required this.patientId, super.key});

  @override
  State<PatientNotesPage> createState() => _PatientNotesPageState();
}

class _PatientNotesPageState extends State<PatientNotesPage> {
  List<Color> noteColor = [
    Colors.purple.shade50,
    ThemeColors.lightPrimary,
    ThemeColors.lightPrimary,
    Colors.indigo.shade100,
    Colors.indigo.shade50,
    Colors.indigo.shade200,
    Colors.blueAccent.shade100,
    Colors.greenAccent.shade100,
    Colors.green.shade50,
    Colors.greenAccent.shade100,
    Colors.blueGrey.shade100,
    Colors.yellow.shade50,
    Colors.yellowAccent.shade100,
    Colors.orange.shade50,
    Colors.orangeAccent.shade100,
    Colors.orange.shade100,
    Colors.red.shade50,
    Colors.red.shade100,
    Colors.pink.shade50,
    Colors.pinkAccent.shade100,
    Colors.grey.shade50,
    Colors.grey.shade100
  ];

  @override
  void initState() {
    super.initState();
    final getPatientNoteBloc = context.read<GetPatientNoteBloc>();
    final getPatientNoteState = getPatientNoteBloc.state;
    if (getPatientNoteState is! GetPatientNoteSuccess) {
      context
          .read<GetPatientNoteBloc>()
          .add(GetPatientNoteEventImplemented(patientId: widget.patientId));
    }
  }

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController = TextEditingController();
    TextEditingController descriptionController = TextEditingController();
    return BlocListener<PatientNoteBloc, PatientNoteState>(
      listener: (context, state) {
        if (state is PatientNoteSuccess) {
          customSnackBar('Note added successfully');
          context
              .read<GetPatientNoteBloc>()
              .add(GetPatientNoteEventImplemented(patientId: widget.patientId));
          titleController.clear();
          descriptionController.clear();

          Navigator.pop(context);
        }
        if (state is PatientNoteError) {
          customSnackBar(state.errorMessage);
        }
      },
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
          backgroundColor: ThemeColors.primary,
          onPressed: () {
            showDialog(
                barrierDismissible: false,
                context: context,
                builder: (context) {
                  return AlertDialog(
                    title: Text('Add Note', style: CustomTextStyle.titleBlack),
                    content: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        TextField(
                          style: CustomTextStyle.titleBlack3,
                          controller: titleController,
                          decoration: InputDecoration(
                            hintText: 'Enter title',
                            hintStyle: CustomTextStyle.titleBlack3,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 20,
                        ),
                        TextField(
                          maxLines: 5,
                          keyboardType: TextInputType.multiline,
                          controller: descriptionController,
                          style: CustomTextStyle.titleBlack3,
                          decoration: InputDecoration(
                            hintText: 'Enter Description',
                            hintStyle: CustomTextStyle.titleBlack3,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                        ),
                        SizedBox(
                          height: 10,
                        ),
                        Row(
                          children: [
                            BlocBuilder<PatientNoteBloc, PatientNoteState>(
                              builder: (context, state) {
                                if (state is PatientNoteLoading) {
                                  return Container();
                                }
                                return Expanded(
                                  child: SubmitButton(
                                    onpressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text('Close',
                                        style: CustomTextStyle.nextStyle),
                                  ),
                                );
                              },
                            ),
                            Expanded(
                              child: BlocBuilder<PatientNoteBloc,
                                  PatientNoteState>(
                                builder: (context, state) {
                                  if (state is PatientNoteLoading) {
                                    return SubmitButton(
                                        onpressed: () {},
                                        child: CircularProgressIndicator(
                                          color: Colors.white,
                                        ));
                                  }

                                  return SubmitButton(
                                    onpressed: () {
                                      if (titleController.text.isEmpty ||
                                          descriptionController.text.isEmpty) {
                                        customSnackBar(
                                            'Please enter title and description');
                                        return;
                                      }

                                      context.read<PatientNoteBloc>().add(
                                          AddPatientNoteEvent(
                                              addParam: AddPatientNoteParam(
                                                  note: descriptionController
                                                      .text,
                                                  title: titleController.text,
                                                  patientId:
                                                      widget.patientId)));
                                    },
                                    child: Text('Save',
                                        style: CustomTextStyle.nextStyle),
                                  );
                                },
                              ),
                            )
                          ],
                        )
                      ],
                    ),
                  );
                });
          },
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        appBar: AppBar(
          title: Text('Notes', style: CustomTextStyle.titleBlack),
          leading: IconButton(
            icon: Icon(Icons.arrow_back),
            onPressed: () {
              Navigator.pop(context);
            },
          ),
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<GetPatientNoteBloc, GetPatientNoteState>(
              builder: (context, state) {
                if (state is GetPatientNoteLoading) {
                  return ShimmerNote(count: 8);
                }

                if (state is GetPatientNoteError) {
                  return LoadingError(
                      txt: state.errorMessage, height: 300, width: 200);
                }
                if (state is GetPatientNoteSuccess) {
                  if (state.patientNoteList.isEmpty) {
                    return EmptyListWatermark(text: 'No Notes Found');
                  }

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [...getNotes(state.patientNoteList)],
                  );
                }

                return Container();
              },
            ),
          ),
        ),
      ),
    );
  }

  List<Widget> getNotes(
    List<PatientNoteEntity> notes,
  ) {
    List<Widget> noteWidgets = [];
    for (int i = 0; i < notes.length; i++) {
      noteWidgets.add(SingleNoteWidget(element: notes[i]));
    }
    return noteWidgets.reversed.toList();
  }
}
