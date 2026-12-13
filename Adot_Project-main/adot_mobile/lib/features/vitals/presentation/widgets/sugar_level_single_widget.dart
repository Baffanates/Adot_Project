import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/shimmer_loading_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class SugarLevelSingleWidget extends StatefulWidget {
  const SugarLevelSingleWidget({super.key});

  @override
  State<SugarLevelSingleWidget> createState() => _SugarLevelSingleWidgetState();
}

class _SugarLevelSingleWidgetState extends State<SugarLevelSingleWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 20),
      child: BlocBuilder<GetAllSugarLevelListBloc, GetAllSugarLevelListState>(
        builder: (context, state) {
          if (state is GetAllSugarLevelListSuccessState) {
            var listItem = SugarLevelEntity(
                unit: "mg/dl",
                value: 0,
                min: 70,
                max: 100,
                updatedAt: null,
                createdAt: DateTime.now());
            if (!state.slList.isEmpty) {
              listItem = state.slList[0];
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
                              AppImages.sugarLogo,
                              height: 30,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text("bloodSugar".tr(), style: GoogleFonts.inter())
                          ],
                        ),
                        Text(
                          listItem.updatedAt != null
                              ? DateFormat.yMMMd().format(listItem.createdAt)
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
                                ? listItem.value.toString()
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
                          text: "minExpectedSugarLevel".tr(),
                          style: GoogleFonts.inter(color: Colors.black),
                        ),
                        TextSpan(
                          text: '${listItem.min}',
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
                          text: "maxExpectedSugarLevel".tr(),
                          style: GoogleFonts.inter(color: Colors.black),
                        ),
                        TextSpan(
                          text: '${listItem.max}',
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
                    "whyLogBloodSugar".tr(),
                    style: GoogleFonts.inter(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "bloodSugarExplanation".tr(),
                    style: GoogleFonts.inter(fontSize: 14),
                    textAlign: TextAlign.justify,
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Align(
                        alignment: Alignment.topCenter,
                        child: ElevatedButton(
                            onPressed: () {
                              context.push(RouteNames.sugarLevelRoute);
                            },
                            child: Text(
                              "seeBloodSugarHistory".tr(),
                              style:
                                  GoogleFonts.inter(color: ThemeColors.primary),
                            ))),
                  )
                ],
              ),
            );
          } else if (state is GetAllSugarLevelListErrorState) {
            return const Text('Network Error');
          } else {
            return const ShimmerLoadingWidget();
          }
        },
      ),
    );
  }
}
