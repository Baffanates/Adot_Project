import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_note_entity.dart';
import 'package:adot_doctor/features/patient/domain/usecases/editPatientNoteUsecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_note/patient_note_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class SingleNoteWidget extends StatelessWidget {
  Color color;
  PatientNoteEntity element;

  SingleNoteWidget(
      {required this.element, this.color = Colors.white, super.key});

  @override
  Widget build(BuildContext context) {
    TextEditingController titleController =
        TextEditingController(text: element.title);
    TextEditingController noteController =
        TextEditingController(text: element.note);

    return GestureDetector(
      onTap: () {
        edit_dialog(context, titleController, noteController);
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 5),
        decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                  color: Colors.grey.withOpacity(0.5),
                  spreadRadius: 5,
                  blurRadius: 7,
                  offset: const Offset(0, 3))
            ]),
        padding: EdgeInsets.only(left: 25, top: 15, bottom: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  DateFormat.MMM().format(element.updatedAt!),
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                      fontSize: 14),
                ),
                Text(
                  DateFormat.d().format(element.updatedAt!),
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: Colors.grey,
                      fontSize: 18),
                )
              ],
            ),
            const SizedBox(
              width: 10,
            ),
            Container(
              width: 1,
              height: 50,
              color: Colors.grey,
            ),
            const SizedBox(
              width: 10,
            ),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        maxLines: 2,
                        element.title,
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w500, fontSize: 16),
                      ),
                      Text(
                        DateFormat.jm().format(DateTime.parse(
                            element.updatedAt.toLocal().toIso8601String())),
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600,
                            color: Colors.grey,
                            fontSize: 12),
                      ),
                    ],
                  ),
                  Text(
                    maxLines: 2,
                    element.note,
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.w400, fontSize: 14),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.end,
                  //   children: [
                  //     Text(
                  //       DateFormat.jm().format(DateTime.parse(
                  //           element.updatedAt.toLocal().toIso8601String())),
                  //       style: GoogleFonts.inter(
                  //           fontWeight: FontWeight.w600,
                  //           color: Colors.grey,
                  //           fontSize: 12),
                  //     ),
                  //     SizedBox(
                  //       width: 30,
                  //     )
                  //   ],
                  // )
                ],
              ),
            ),
            const SizedBox(
              width: 20,
            )
          ],
        ),
      ),
    );
  }

  Future<dynamic> edit_dialog(
      BuildContext context,
      TextEditingController titleController,
      TextEditingController noteController) {
    return showDialog(
        barrierDismissible: false,
        context: context,
        builder: (context) {
          return AlertDialog(
            title: Text('Edit Note', style: CustomTextStyle.titleBlack),
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: titleController,
                  style: CustomTextStyle.titleBlack3,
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
                  controller: noteController,
                  maxLines: 5,
                  keyboardType: TextInputType.multiline,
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
                            child:
                                Text('Close', style: CustomTextStyle.nextStyle),
                          ),
                        );
                      },
                    ),
                    Expanded(
                      child: BlocBuilder<PatientNoteBloc, PatientNoteState>(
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
                                  noteController.text.isEmpty) {
                                customSnackBar(
                                    'Please enter title and description');
                                return;
                              }

                              context.read<PatientNoteBloc>().add(
                                  EditPatientNoteEvent(
                                      editParam: EditPatientNoteParam(
                                          note: noteController.text,
                                          title: titleController.text,
                                          noteId: element.id)));
                            },
                            child:
                                Text('Edit', style: CustomTextStyle.nextStyle),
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
  }
}
