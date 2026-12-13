// import 'package:adot_mobile/core/colors/colors.dart';
// import 'package:adot_mobile/core/constants/app_images.dart';
// import 'package:adot_mobile/core/routes/route_names.dart';
// import 'package:adot_mobile/features/doctor_request/domain/entity/doctor_entity.dart';
// import 'package:adot_mobile/features/doctor_request/domain/usecase/update_status_usecase.dart';
// import 'package:adot_mobile/features/doctor_request/presentation/bloc/update_status/update_status_bloc_bloc.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:go_router/go_router.dart';
// import 'package:google_fonts/google_fonts.dart';

// class DoctorInformation extends StatefulWidget {
//   DoctorInformation({super.key, required this.extra});
//   DoctorInformationExtra extra;

//   @override
//   State<DoctorInformation> createState() => _DoctorInformationState();
// }

// class _DoctorInformationState extends State<DoctorInformation> {
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: Row(
//             children: [
//               const CircleAvatar(
//                 radius: 30,
//                 backgroundColor: ThemeColors.lightPrimary,
//                 backgroundImage: AssetImage(AppImages.botIcon),
//               ),
//               Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Text(
//                     '${widget.extra.doctorEntity.firstName} ${widget.extra.doctorEntity.lastName}',
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w500,
//                       fontSize: 16,
//                     ),
//                   ),
//                   Text(
//                     widget.extra.doctorEntity.fieldOfSpecialization,
//                     style: const TextStyle(
//                       fontWeight: FontWeight.w400,
//                       fontSize: 14,
//                     ),
//                   ),
//                 ],
//               ),
//             ],
//           ),
//         ),
//         body: Column(
//           children: [
//             Wrap(
//               children: [
//                 DoctorElement("Number of Years", "10"),
//                 DoctorElement("Hospital", "10"),
//                 DoctorElement("Total Consultations", "10"),
//                 DoctorElement("Active Consultations", "10")
//               ],
//             ),
//             const Text("Additional Information"),
//             Row(
//               children: [
//                 DoctorElement("Specialization", "10"),
//                 DoctorElement("Phone Number", "10"),
//                 DoctorElement("Availability", "10"),
//               ],
//             ),
//             Row(
//               mainAxisAlignment: MainAxisAlignment.end,
//               children: [
//                 TextButton(onPressed: () {}, child: const Text("Reject")),
//                 const SizedBox(
//                   width: 10,
//                 ),
//                 TextButton(onPressed: () {}, child: const Text("Accept"))
//               ],
//             )
//           ],
//         ));
//   }
// }

// class DoctorInformationExtra {
//   DoctorEntity doctorEntity;

//   DoctorInformationExtra(this.doctorEntity);
// }

// class DoctorElement extends StatelessWidget {
//   DoctorElement(this.title, this.subtitle, {super.key});

//   String title;
//   String subtitle;

//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         Text(
//           title,
//           style: const TextStyle(
//             color: ThemeColors.primary,
//             fontSize: 15,
//           ),
//         ),
//         Text(
//           subtitle,
//           style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w400),
//         )
//       ],
//     );
//   }
// }
