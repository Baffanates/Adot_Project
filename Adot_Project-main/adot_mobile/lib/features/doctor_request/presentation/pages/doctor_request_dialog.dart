
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
import 'package:adot_mobile/features/doctor_request/presentation/bloc/update_status/update_status_bloc_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';


class DoctorRequestDialog extends StatefulWidget {
  DoctorRequestDialog({
    super.key,
    required this.doctorEntity,
  });

  DoctorEntity doctorEntity;

  @override
  State<DoctorRequestDialog> createState() => _DoctorRequestDialogState();
}

class _DoctorRequestDialogState extends State<DoctorRequestDialog> {
  void onPressed(bool status) {
    if (widget.doctorEntity.requestStatus != status) {
      context.read<UpdateStatusBlocBloc>().add(UpdateStatusEvent(
          UpdateStatusParams(widget.doctorEntity.documentId)));
    }
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext innerContext) {
    return AlertDialog(
      content: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Image.asset(
                      AppImages.requestIcon,
                      width: 20,
                      height: 20,
                    ),
                    const SizedBox(
                      width: 5,
                    ),
                    const Text("New Request"),
                  ],
                ),
                IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                    },
                    icon: const Icon(Icons.close)),
              ],
            ),
            const SizedBox(
              height: 10,
            ),
            Text.rich(
              TextSpan(
                  text: 'Dr. ${widget.doctorEntity.firstName} ${widget.doctorEntity.lastName}',
                  style: GoogleFonts.inter(
                      color: ThemeColors.primary, fontSize: 17, fontWeight: FontWeight.w500),
                  children: [
                    TextSpan(
                        text: ' is requesting your approval to access your information to start your consultation. Please review the request and respond with your decision.',
                        style: GoogleFonts.inter(
                            color: Colors.black, fontSize: 17, fontWeight: FontWeight.normal))
                  ]),
              textAlign: TextAlign.start,
            ),
            
            const SizedBox(
              height: 10,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                // GestureDetector(
                //     onTap: () {
                //       context.push(RouteNames.doctorInformationRoute,
                //           extra: DoctorInformationExtra(widget.doctorEntity));
                //     },
                //     child: Text(
                //       "See Request",
                //       style: GoogleFonts.inter(
                //           color: ThemeColors.primary, fontSize: 15),
                //     )),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    GestureDetector(
                      onTap: () => onPressed(true),
                      child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Icon(
                            Icons.close,
                            color: Colors.white,
                          )),
                    ),
                    const SizedBox(
                      width: 10,
                    ),
                    GestureDetector(
                      onTap: () => onPressed(false),
                      child: Container(
                          width: 30,
                          height: 30,
                          decoration: BoxDecoration(
                              color: Colors.green,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Icon(
                            Icons.check,
                            color: Colors.white,
                          )),
                    ),
                  ],
                )
              ],
            )
          ]),
    );
  }
}
