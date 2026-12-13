import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/patient/domain/entities/patient_entity.dart';
import 'package:adot_doctor/features/patient/presentation/pages/patient_information_tab.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class PatientTile extends StatelessWidget {
  PatientEntity patientEntity;
  PatientTile(this.patientEntity);
  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        ListTile(
          leading: CircleAvatar(
            radius: 26,
            backgroundImage: NetworkImage(patientEntity.profilePicture ??
                'https://i.pravatar.cc/150?img=1'),
          ),
          title: Text(
            "${patientEntity.firstName} ${patientEntity.lastName}",
            style: TextStyle(
              color: ThemeColors.coolGray600,
              fontWeight: FontWeight.w500,
              fontSize: 16,
            ),
          ),
          subtitle: Text(
            getTrimester(patientEntity.trimester),
            style: TextStyle(
              color: ThemeColors.coolGray400,
              fontWeight: FontWeight.w400,
              fontSize: 14,
            ),
          ),
          onTap: () {
            context.push(RouteNames.patientRoute,
                extra: GeneralPatientInformationExtra(
                    patientId: patientEntity.id!));
          },
          trailing: Column(
            children: [
              Container(
                margin: const EdgeInsets.only(left: 10),
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                    color: !patientEntity.requestStatus!
                        ? const Color(0XFFDCFCE7)
                        : Color(0xFFFFEDD5),
                    borderRadius: BorderRadius.circular(20)),
                child: Text(
                  !patientEntity.requestStatus!  ? "Active" : "Pending",
                  style: GoogleFonts.inter(
                      fontWeight: FontWeight.w600,
                      color: !patientEntity.requestStatus!
                          ? const Color(0xFF15803D)
                          : Color(0xFFC2410C),
                      fontSize: 11),
                ),
              ),
              SizedBox(height: 2,),
              Text(
                "${patientEntity.weekofPregnancy} Weeks",
                style: TextStyle(
                  color: ThemeColors.coolGray400,
                  fontWeight: FontWeight.w400,
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
        const Divider(
          height: 1.0,
          color: ThemeColors.coolGray200,
        ),
      ],
    );
  }
}

// Write me a fn to get the string reporesentation of a trimester

String getTrimester(int? trimester) {
  switch (trimester) {
    case 1:
      return '1st trimester';
    case 2:
      return '2nd trimester';
    case 3:
      return '3rd trimester';
    case 4:
      return 'Post partum';
    default:
      return '';
  }
}
