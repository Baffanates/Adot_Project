import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';

import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';

import 'package:adot_mobile/features/vitals/presentation/widgets/shimmer_loading_widget.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class WeightSingleWidget extends StatefulWidget {
  WeightSingleWidget({super.key});

  @override
  State<WeightSingleWidget> createState() => _WeightSingleWidgetState();
}

class _WeightSingleWidgetState extends State<WeightSingleWidget> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 20, bottom: 20),
      child: BlocBuilder<GetAllWeightListBloc, GetAllWeightListState>(
        builder: (context, state) {
          if (state is GetAllWeightListSuccessState) {
            var listItem = WeightEntity(
                unit: "kg",
                valueKg: 0,
                updatedAt: null,
                createdAt: DateTime.now());
            if (state.weightEntity.isNotEmpty) {
              listItem = state.weightEntity[0];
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
                              AppImages.weightNew,
                              height: 30,
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            Text(
                              "weight".tr(),
                              style: GoogleFonts.inter(),
                            )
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
                                ? listItem.unit == 'kg'
                                    ? listItem.valueKg.toString()
                                    : listItem.valueLb.toString()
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
                                    fontWeight: FontWeight.normal,
                                    color: ThemeColors.subTextColor,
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
                  listItem.updatedAt != null
                      ? Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            listItem.flag != 'Normal'
                                ? RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                            text: "lowerWeightScale".tr(),
                                            style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontStyle: FontStyle.italic)),
                                      ],
                                    ),
                                  )
                                : SizedBox(
                                    height: 0,
                                  ),
                          ],
                        )
                      : Container(),
                  const SizedBox(
                    height: 10,
                  ),
                  Text(
                    "whyTrackWeight".tr(),
                    style: GoogleFonts.inter(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "weightTrackingExplanation".tr(),
                    textAlign: TextAlign.justify,
                    style: GoogleFonts.inter(fontSize: 14),
                  ),
                  Container(
                    margin: const EdgeInsets.symmetric(vertical: 10),
                    child: Align(
                        alignment: Alignment.topCenter,
                        child: ElevatedButton(
                            onPressed: () {
                              context.push(RouteNames.weightRoute);
                            },
                            child: Text(
                              "seeWeightHistory".tr(),
                              style:
                                  GoogleFonts.inter(color: ThemeColors.primary),
                            ))),
                  )
                ],
              ),
            );
          } else if (state is GetAllWeightListErrorState) {
            return const Text('Network Error');
          } else {
            return const ShimmerLoadingWidget();
          }
        },
      ),
    );
  }
}
