import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/graph_shimmer.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PatientInfoAppbar extends StatelessWidget {
  const PatientInfoAppbar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PatientInfoBloc, PatientInfoState>(
      builder: (context, state) {
        if (state is PatientInfoLoading) {
          return Container(
              padding: EdgeInsets.all(10),
              child: Row(
                children: [
                  ShimmerLoadingWidget(
                    height: 50,
                    width: 50,
                    borderRadius: 100,
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShimmerLoadingWidget(
                            height: 10,
                            width: 70,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          ShimmerLoadingWidget(
                            height: 10,
                            width: 100,
                          ),
                        ],
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          ShimmerLoadingWidget(
                            height: 10,
                            width: 100,
                          ),
                          SizedBox(
                            width: 10,
                          ),
                          ShimmerLoadingWidget(
                            height: 10,
                            width: 70,
                          )
                        ],
                      )
                    ],
                  ),
                  Expanded(
                    child: SizedBox(),
                  ),
                  ShimmerLoadingWidget(
                    height: 50,
                    width: 50,
                    borderRadius: 10,
                  )
                ],
              ));
        }
        if (state is PatientInfoSuccess) {
          final patientInfo = state.patientEntity;

          return Container(
            child: Row(
              children: [
                IconButton(
                  onPressed: () {
                    context.pop();
                  },
                  icon: Icon(Icons.arrow_back),
                ),
                CircleAvatar(
                  radius: 30,
                  backgroundColor: ThemeColors.lightPrimary,
                  backgroundImage: patientInfo.profilePicture != null
                      ? NetworkImage(patientInfo.profilePicture!)
                          as ImageProvider<Object>
                      : AssetImage(AppImages.womanAvater),
                ),
                SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${patientInfo.firstName} ${patientInfo.lastName}',
                      style: CustomTextStyle.titleBlack,
                    ),
                    Text(
                      patientTrimister(patientInfo.trimester!),
                      style: CustomTextStyle.bodyGraySmall,
                    ),
                  ],
                ),
                Expanded(
                  child: SizedBox(),
                ),
                Container(
                  padding: EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: ThemeColors.lightPrimary,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(
                    Icons.chat,
                    color: ThemeColors.primary,
                  ),
                )
              ],
            ),
          );
        }

        return Container();
      },
    );
  }

  String patientTrimister(int trimester) {
    if (trimester == 1) {
      return 'First Trimester';
    } else if (trimester == 2) {
      return 'Second Trimester';
    } else if (trimester == 3) {
      return 'Third Trimester';
    }

    return '';
  }
}
