import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class DidYouKnowCard extends StatelessWidget {
  const DidYouKnowCard({super.key});

  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;

    return BlocBuilder<DidYouKnowBloc, DidYouKnowState>(
      builder: (context, state) {
        if (state is DidYouKnowSuccessState) {
          return GestureDetector(
            onTap: () {
              showGeneralDialog(
                context: context,
                barrierDismissible: true,
                barrierLabel:
                    MaterialLocalizations.of(context).modalBarrierDismissLabel,
                barrierColor: Colors.black54,
                transitionDuration: const Duration(milliseconds: 200),
                pageBuilder: (BuildContext buildContext, Animation animation,
                    Animation secondaryAnimation) {
                  return dialog(context, width, state.didYouKnowEntity.day);
                },
              );
            },
            child: Container(
              width: width * 0.3,
              decoration: BoxDecoration(
                color: ThemeColors.appOrangeColor,
                borderRadius: BorderRadius.circular(15),
              ),
              margin: const EdgeInsets.all(5),
              padding: const EdgeInsets.all(10),
              child: Column(
                  verticalDirection:
                      UserSimplePrefernce.getLanguage() == 'English'
                          ? VerticalDirection.down
                          : VerticalDirection.up,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'didYouKnow'.tr(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                    Text(
                      state.didYouKnowEntity.category.toLowerCase(),
                      textAlign: TextAlign.center,
                      style: GoogleFonts.inter(
                          fontSize: 17,
                          fontWeight: FontWeight.w600,
                          color: Colors.white),
                    ),
                  ]),
            ),
          );
        }
        return Container();
      },
    );
  }

  Widget dialog(context, double width, int day) {
    return Center(
      child: BlocBuilder<DidYouKnowPreviousBloc, DidYouKnowPreviousState>(
        builder: (context, state) {
          if (state is DidYouKnowPreviousLoading) {
            return didYouKnowLoadingWidget(context, width);
          }
          if (state is DidYouKnowPreviousSuccessState) {
            return didYouKnowSuccessWidget(state, context, width, day);
          } else {
            return Container();
          }
        },
      ),
    );
  }

  Material didYouKnowSuccessWidget(DidYouKnowPreviousSuccessState state,
      BuildContext context, double width, int day) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {
                  if (state.didYouKnowEntity.day > 1) {
                    context.read<DidYouKnowPreviousBloc>().add(
                        DidYouKnowEventByDay(state.didYouKnowEntity.day - 1));
                  } else {
                    Navigator.pop(context);
                  }
                },
                icon: Icon(
                  Icons.arrow_back_ios,
                  color: Colors.white,
                  size: 20,
                ),
              ),
              Expanded(
                child: Container(
                  // width: width * 0.,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  // padding: const EdgeInsets.all(10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: ThemeColors.appOrangeColor,
                          borderRadius: BorderRadius.only(
                            topLeft: Radius.circular(15),
                            topRight: Radius.circular(15),
                          ),
                        ),
                        padding: EdgeInsets.all(16),
                        child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'didYouKnow'.tr(),
                                style: GoogleFonts.lobster(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white),
                              ),
                              IconButton(
                                icon: Icon(Icons.close, color: Colors.white),
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                              )
                            ]),
                      ),
                      Container(
                        color: Colors.white,
                        child: Stack(children: [
                          Positioned(
                            bottom: 0,
                            left: 5,
                            child: Image.asset(AppImages.quizBunny,
                                width: 100, height: 100),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    left: 16, top: 16, bottom: 16, right: 8),
                                child: Text(
                                  state.didYouKnowEntity.text,
                                  style: GoogleFonts.lindenHill(
                                      fontSize: 20, color: Colors.black),
                                  textAlign: TextAlign.end,
                                ),
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Padding(
                                padding: EdgeInsets.only(right: 16, bottom: 16),
                                child: Text(
                                    "${"day".tr()} ${state.didYouKnowEntity.day} ",
                                    style: GoogleFonts.lobster(
                                        fontSize: 25,
                                        fontWeight: FontWeight.w600,
                                        color: ThemeColors.appOrangeColor)),
                              ),
                            ],
                          ),
                        ]),
                      )
                    ],
                  ),
                ),
              ),
              state.didYouKnowEntity.day < day
                  ? IconButton(
                      onPressed: () {
                        if (state.didYouKnowEntity.day < 270) {
                          context.read<DidYouKnowPreviousBloc>().add(
                              DidYouKnowEventByDay(
                                  state.didYouKnowEntity.day + 1));
                        } else {
                          Navigator.pop(context);
                        }
                      },
                      icon: Icon(
                        Icons.arrow_forward_ios,
                        color: Colors.white,
                        size: 20,
                      ),
                    )
                  : SizedBox(
                      width: 25,
                    )
            ],
          ),
        ],
      ),
    );
  }

  Material didYouKnowLoadingWidget(BuildContext context, double width) {
    return Material(
      color: Colors.transparent,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.arrow_back_ios,
                color: Colors.transparent,
                size: 25,
              ),
              Container(
                width: width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                ),
                padding: const EdgeInsets.all(10),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: ThemeColors.appOrangeColor,
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(15),
                          topRight: Radius.circular(15),
                        ),
                      ),
                      padding: EdgeInsets.all(16),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              'didYouKnow'.tr(),
                              style: GoogleFonts.lobster(
                                  fontSize: 16,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.white),
                            ),
                            IconButton(
                              icon: Icon(Icons.close, color: Colors.white),
                              onPressed: () {
                                Navigator.pop(context);
                              },
                            )
                          ]),
                    ),
                    Container(
                      color: Colors.white,
                      child: Stack(children: [
                        Positioned(
                          bottom: 0,
                          left: 5,
                          child: Image.asset(AppImages.quizBunny,
                              width: 100, height: 100),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Padding(
                                padding: const EdgeInsets.only(
                                    left: 16, top: 16, bottom: 16, right: 8),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        width: width - width * 0.3,
                                        height: 15,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        width: width - width * 0.5,
                                        height: 15,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                    SizedBox(
                                      height: 15,
                                    ),
                                    Shimmer.fromColors(
                                      baseColor: Colors.grey[300]!,
                                      highlightColor: Colors.grey[100]!,
                                      child: Container(
                                        width: width - width * 0.7,
                                        height: 15,
                                        decoration: BoxDecoration(
                                          color: Colors.white,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                      ),
                                    ),
                                  ],
                                )),
                            SizedBox(
                              height: 20,
                            ),
                            Padding(
                              padding: EdgeInsets.only(right: 16, bottom: 16),
                              child: Shimmer.fromColors(
                                baseColor: Colors.grey[300]!,
                                highlightColor: Colors.grey[100]!,
                                child: Container(
                                  width: 70,
                                  height: 15,
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(
                              height: 15,
                            )
                          ],
                        ),
                      ]),
                    )
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
