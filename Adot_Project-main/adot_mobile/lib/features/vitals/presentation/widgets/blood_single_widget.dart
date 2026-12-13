import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/shimmer_loading_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class BloodPressureSingleWidget extends StatefulWidget {
  BloodPressureSingleWidget({super.key});
  @override
  State<BloodPressureSingleWidget> createState() => _WeightSingleWidgetState();
}

class _WeightSingleWidgetState extends State<BloodPressureSingleWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 20),
      child: BlocBuilder<GetAllBpListBloc, GetAllBpListState>(
        builder: (context, state) {
          if (state is GetAllBPListSuccessState) {
            var listItem = BloodPressureEntity(
                unit: "mm/hg",
                systolic: 0,
                diastolic: 0,
                sysmin: 90,
                sysmax: 120,
                diamin: 60,
                diamax: 89,
                updatedAt: null,
                createdAt: DateTime.now());
            if (!state.bpList.isEmpty) {
              listItem = state.bpList[0];
            }

            return Container(
              decoration: BoxDecoration(
                  color: Colors.white, borderRadius: BorderRadius.circular(10)),
              child: ExpansionTile(
                childrenPadding: const EdgeInsets.all(10),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                trailing: const Icon(Icons.info_outline),
                title: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            Image.asset(
                              AppImages.heart,
                              height: 30,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "bloodPressure".tr(),
                              style: GoogleFonts.inter(),
                            )
                          ],
                        ),
                        Text(
                          listItem.updatedAt != null
                              ? DateFormat.yMMMd().format(listItem.updatedAt!)
                              : "",
                          style: GoogleFonts.inter(),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        RichText(
                          text: TextSpan(
                            text: listItem.updatedAt != null
                                ? '${listItem.systolic}/${listItem.diastolic}'
                                : "noData".tr(),
                            style: GoogleFonts.inter(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                                fontSize: 18),
                            children: <TextSpan>[
                              TextSpan(
                                text: listItem.updatedAt != null
                                    ? listItem.unit.toLowerCase()
                                    : "",
                                style: GoogleFonts.inter(
                                    color: ThemeColors.subTextColor,
                                    fontWeight: FontWeight.normal,
                                    fontSize: 12),
                              ),
                            ],
                          ),
                        ),
                        listItem.updatedAt != null
                            ? Container(
                                height: 8,
                                width: 50,
                                decoration: BoxDecoration(
                                    color: listItem.flag == 'Normal'
                                        ? Colors.green
                                        : const Color(0XFFFF5E3B),
                                    borderRadius: BorderRadius.circular(10)),
                              )
                            : Container(),
                      ],
                    )
                  ],
                ),
                textColor: Colors.black,
                iconColor: Colors.black,
                children: [
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "minExpectedBP".tr(),
                          style: GoogleFonts.inter(color: Colors.black),
                        ),
                        TextSpan(
                          text:
                              '${listItem.sysmin ?? "--"}/${listItem.diamin ?? "--"}',
                          style: GoogleFonts.inter(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: ' ${listItem.unit.toLowerCase()}',
                          style: GoogleFonts.inter(
                              color: ThemeColors.subTextColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  RichText(
                    text: TextSpan(
                      children: [
                        TextSpan(
                          text: "maxExpectedBP".tr(),
                          style: GoogleFonts.inter(color: Colors.black),
                        ),
                        TextSpan(
                          text:
                              '${listItem.sysmax ?? "--"}/${listItem.diamax ?? "--"}',
                          style: GoogleFonts.inter(
                              color: Colors.black, fontWeight: FontWeight.bold),
                        ),
                        TextSpan(
                          text: ' ${listItem.unit.toLowerCase()}',
                          style: GoogleFonts.inter(
                              color: ThemeColors.subTextColor,
                              fontSize: 12,
                              fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "whyTrackBloodPressure".tr(),
                    style: GoogleFonts.inter(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "bloodPressureExplanation".tr(),
                    style: GoogleFonts.inter(
                      fontSize: 14,
                    ),
                    textAlign: TextAlign.justify,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Align(
                        alignment: Alignment.topCenter,
                        child: ElevatedButton(
                            onPressed: () {
                              context.push(RouteNames.bloodPressureRoute);
                            },
                            child: Text(
                              "seeBloodPressureHistory".tr(),
                              style:
                                  GoogleFonts.inter(color: ThemeColors.primary),
                            ))),
                  )
                ],
              ),
            );
          } else if (state is GetAllBPListErrorState) {
            return const Text('Network Error');
          } else {
            return const ShimmerLoadingWidget();
          }
        },
      ),
    );
  }
}
