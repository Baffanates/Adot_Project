import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/format_trimester_superscript.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/pregnancy_information_placeholder.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/profile_picture_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:wave/config.dart';
import 'package:wave/wave.dart';
import 'dart:math';
import 'dart:ui';

class PregnancyInfoWidget extends StatefulWidget {
  PregnancyInfoWidget({
    super.key,
    required this.goToSettings,
  });
  VoidCallback goToSettings;

  @override
  State<PregnancyInfoWidget> createState() => _PregnancyInfoWidgetState();
}

class _PregnancyInfoWidgetState extends State<PregnancyInfoWidget> {
  @override
  void initState() {
    super.initState();
  }

  Widget _imageShimmer(double width, double height) {
    return Container(
        margin: const EdgeInsets.only(top: 25),
        padding: const EdgeInsets.all(5),
        decoration: BoxDecoration(
          shape: BoxShape.circle, // Set the shape to a circle
          border: Border.all(
            color: Colors.white,
            width: 2.0,
          ),
        ),
        width: width,
        height: height,
        child: ClipOval(
            child: Shimmer.fromColors(
          direction: ShimmerDirection.ltr,
          baseColor: const Color.fromARGB(255, 236, 235, 235),
          highlightColor: const Color(0xffF9F8F8),
          child: Container(
            height: height,
            width: width,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              color: Colors.white,
            ),
          ),
        )));
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Stack(
      children: [
        Container(
          height: MediaQuery.of(context).size.height * 0.54,
          // color: Colors.white,
          child: Transform.rotate(
            angle: pi,
            child: WaveWidget(
              size: const Size(double.infinity, double.infinity),
              //user Stack() widget to overlap content and waves
              config: CustomConfig(
                gradients: [
                  [
                    const Color.fromRGBO(243, 164, 91, 0.44),
                    const Color.fromRGBO(191, 115, 203, 0.37),
                    const Color.fromRGBO(234, 77, 86, 0.45),
                  ],
                  [
                    const Color.fromRGBO(243, 164, 91, 0.42),
                    const Color.fromRGBO(191, 115, 203, 0.4),
                    const Color.fromRGBO(234, 77, 86, 0.36),
                  ],
                  [
                    const Color.fromRGBO(243, 164, 91, 0.26),
                    const Color.fromRGBO(191, 115, 203, 0.22),
                    const Color.fromRGBO(234, 77, 86, 0.25),
                  ]
                ],
                durations: [35000, 19440, 10800],
                heightPercentages: [0.07, 0.1, 0.12],
                gradientBegin: Alignment.bottomRight,
                gradientEnd: Alignment.topLeft,
              ),
              waveAmplitude: 24.00, //depth of curves
              waveFrequency: 2, //number of curves in waves
              // backgroundColor: Colors.white, //background colors
            ),
          ),
        ),
        Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Align(
                    alignment: Alignment.topLeft,
                    child: GestureDetector(
                      onTap: () {
                        context.push(RouteNames.settingsPageRoute);
                      },
                      child: BlocBuilder<SettingBloc, SettingState>(
                        builder: (context, state) {
                          if (state is SettingLoaded) {
                            return ProfilePictureWidget(
                              image: state.profileImage!,
                              width: width * 0.17,
                              height: width * 0.17,
                              color: Colors.white,
                            );
                          }
                          return _imageShimmer(width * 0.15, width * 0.15);
                        },
                      ),
                    ),
                  ),
                  Row(
                    children: [
                      // AvailableCoin(
                      //   startColor: Color(0xFF673AB7),
                      //   endColor: Color(0xFFBA68C8),
                      //   size: 30,
                      // ),
                      GestureDetector(
                        onTap: () {
                          context.push(RouteNames.notificationRoute);
                        },
                        child: BlocBuilder<NewNotificationBloc,
                            NewNotificationState>(
                          builder: (context, state) {
                            if (state is NewNotificationNumberState) {
                              return Stack(
                                children: [
                                  Icon(
                                    Icons.notifications,
                                    color: Colors.white,
                                    size: 30,
                                  ),
                                  state.number == 0
                                      ? Container()
                                      : Positioned(
                                          top: -3,
                                          right: 0,
                                          child: Container(
                                            padding: const EdgeInsets.all(5),
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                color: ThemeColors.primary),
                                            child: Text(
                                              '${state.number}',
                                              style: TextStyle(
                                                color: Colors.white,
                                                fontSize: 10,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ),
                                        ),
                                ],
                              );
                            }
                            return Icon(
                              Icons.notifications,
                              color: Colors.white,
                              size: 30,
                            );
                          },
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
            BlocBuilder<PregnancyDataBloc, PregnancyDataState>(
              builder: (context, state) {
                if (state is PregnancyDataLoaded) {
                  return Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        state.pregnancyData.trimester
                                            .toString(),
                                        style: const TextStyle(
                                          fontSize: 28,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                        ),
                                      ),
                                      Text(
                                        formatTrimesterSuperScript(
                                            state.pregnancyData.trimester),
                                        style: const TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          fontFeatures: [
                                            FontFeature.superscripts()
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                  Text(
                                    'trimester'.tr(),
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w300,
                                      color: Color.fromRGBO(255, 238, 244, 1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            SizedBox(
                              width: width * 0.4,
                              height: width * 0.4,
                              child: Stack(
                                fit: StackFit.expand,
                                children: <Widget>[
                                  CircularProgressIndicator(
                                    strokeCap: StrokeCap.round,
                                    value: state.pregnancyData.progressPercent /
                                        100,
                                    strokeWidth:
                                        18, // Set the thickness of the progress indicator
                                    backgroundColor: const Color.fromRGBO(
                                        255,
                                        176,
                                        203,
                                        1), // Set the background color of the progress indicator
                                    valueColor: const AlwaysStoppedAnimation<
                                            Color>(
                                        Colors
                                            .white), // Set the color of the progress indicator
                                  ),
                                  Image.asset(AppImages.dashboardBabyImage),
                                ],
                              ),
                            ),
                            const SizedBox(
                              width: 20,
                            ),
                            Expanded(
                              child: Column(
                                children: [
                                  CustomImageWidget(
                                    imageUrl: state.pregnancyData.largeImageUrl,
                                    width: 50,
                                    height: 50,
                                  ),
                                  Text(
                                    "babySize".tr(),
                                    maxLines: 2,
                                    textAlign: TextAlign.center,
                                    style: const TextStyle(
                                      fontSize: 18,
                                      fontWeight: FontWeight.w300,
                                      color: Color.fromRGBO(255, 238, 244, 1),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 30,
                        ),
                        Text(
                          "${state.pregnancyData.months} ${"months".tr()} ${"and".tr()}  ${state.pregnancyData.remainingDays} ${"days".tr()} ${"left".tr()}", // Place "trimester" on a new line
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                            color: Color.fromRGBO(255, 238, 244, 1),
                          ),
                        ),
                      ],
                    ),
                  );
                }
                return PregnancyInformationPlaceHolder();
              },
            ),
          ],
        ),
      ],
    );
  }
}
