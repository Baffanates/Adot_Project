import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/setting_widget_button.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/info_widget.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/privacy_and_terms_widget.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/profile_picture_widget.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/setting_widget_button.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  Shimmer _settingLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: height * 0.1,
            width: width * 0.2,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                height: width * 0.08,
                width: width * 0.45,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                height: width * 0.04,
                width: width * 0.3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4),
                height: width * 0.04,
                width: width * 0.3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          )
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    context.read<SettingBloc>().add(GetSettingEvent());
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [
                    Color(0x531444A6),
                    Color(0xffDB82A8),
                    Color(0xff615392)
                  ]),
            ),
            child: SafeArea(
              child: Column(
                children: [
                  Stack(
                    // mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Align(
                        alignment: Alignment.topLeft,
                        child: GestureDetector(
                            onTap: () {
                              context.pop();
                            },
                            child: const Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                            )),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          "settings".tr(),
                          style: GoogleFonts.inter(
                              fontSize: 18, color: Colors.white),
                        ),
                      )
                    ],
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.03,
                  ),
                  Container(
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20))),
                    child: BlocBuilder<SettingBloc, SettingState>(
                      builder: (context, state) {
                        if (state is SettingLoading) {
                          return _settingLoadingShimmer();
                        } else if (state is SettingLoaded) {
                          return Row(
                            children: [
                              ProfilePictureWidget(
                                  height: width * 0.2,
                                  width: width * 0.2,
                                  image: state.profileImage!,
                                  color: Colors.white),
                              SizedBox(
                                width: width * 0.05,
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      '${state.firstName} ${state.lastName}',
                                      overflow: TextOverflow.ellipsis,
                                      style: GoogleFonts.inter(
                                        fontSize: 24,
                                        color: Colors.black,
                                      ),
                                    ),
                                    state.email != null
                                        ? InfoWidget(
                                            icon: Icons.email,
                                            text: state.email!)
                                        : const SizedBox(),
                                    state.phoneNumber != null
                                        ? InfoWidget(
                                            icon: Icons.phone,
                                            text: state.phoneNumber!)
                                        : SizedBox(),
                                  ],
                                ),
                              )
                            ],
                          );
                        } else {
                          return Row(
                            children: [
                              ProfilePictureWidget(
                                  height: width * 0.2,
                                  width: width * 0.2,
                                  image: "",
                                  color: Colors.white),
                              const SizedBox(
                                width: 20,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "-----",
                                    style: GoogleFonts.inter(
                                        fontSize: 25, color: Colors.black),
                                  ),
                                  InfoWidget(icon: Icons.email, text: "-----"),
                                  InfoWidget(
                                      icon: Icons.phone, text: "+251-----"),
                                ],
                              )
                            ],
                          );
                        }
                      },
                    ),
                  ),
                  SizedBox(
                    height: height * 0.05,
                  ),
                  Container(
                    padding: const EdgeInsets.all(15),
                    decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius:
                            const BorderRadius.all(Radius.circular(20))),
                    child: Column(
                      children: [
                        CustomSettingWidgetButton(
                            text: "emergencyContacts".tr(),
                            onTap: () {
                              context.push(RouteNames.emergencyContactsRoute);
                            }),
                        CustomSettingWidgetButton(
                            text: "accountSettings".tr(),
                            onTap: () {
                              context.push(RouteNames.accountSettingsRoute);
                            }),
                        CustomSettingWidgetButton(
                            text: "feedback".tr(),
                            onTap: () {
                              context.push(RouteNames.feedbackRoute);
                            }),
                        CustomSettingWidgetButton(
                            text: "changePassword".tr(),
                            onTap: () {
                              context.push(RouteNames.changePasswordPageRoute);
                            }),
                        CustomSettingWidgetButton(
                            text: "about".tr(),
                            onTap: () {
                              context.push(RouteNames.aboutPageRoute);
                            }),
                        const SizedBox(
                          height: 30,
                        ),
                        PrivacyAndTermsWidget(),
                        const Text(
                          "Adot",
                          style: TextStyle(
                              fontWeight: FontWeight.w400,
                              fontSize: 60,
                              color: Color(0x45124A1F),
                              fontFamily: 'Miama'),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
