import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/weight_modal.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:intl/intl.dart';

class Weight extends StatefulWidget {
  const Weight({super.key});

  @override
  State<Weight> createState() => _WeightState();
}

class _WeightState extends State<Weight> {
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    Future<dynamic> bottomModal(BuildContext context,
        {WeightEntity? weightId}) {
      return showModalBottomSheet(
          isScrollControlled: true,
          showDragHandle: true,
          enableDrag: true,
          context: context,
          builder: (context) {
            return WeightModal(
              weightEntity: weightId,
            );
          });
    }

    return BlocBuilder<GetAllWeightListBloc, GetAllWeightListState>(
      builder: (context, state) {
        if (state is GetAllWeightListSuccessState) {
          List<WeightEntity> resultList = state.weightEntity.reversed.toList();
          if (resultList.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  SizedBox(
                    height: 200,
                    width: 200,
                    child: Opacity(
                      opacity: 0.5,
                      child: Image.asset(
                        AppImages.emptyList,
                      ),
                    ),
                  ),
                  Text(
                    "noData".tr(),
                    style: GoogleFonts.inter(
                      fontSize: 18,
                      color: ThemeColors.waterMarkColor,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            );
          }
          return ListView.builder(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              reverse: true,
              itemCount: resultList.length,
              itemBuilder: (context, index) {
                return Column(
                  children: [
                    Slidable(
                      endActionPane: ActionPane(
                        motion: const ScrollMotion(),
                        children: [
                          SlidableAction(
                            flex: 1,
                            onPressed: (context) {
                              bottomModal(context, weightId: resultList[index]);
                            },
                            backgroundColor:
                                const Color.fromRGBO(255, 174, 99, 100),
                            foregroundColor: Colors.white,
                            icon: Icons.edit,
                            spacing: 6,
                            label: 'edit'.tr(),
                          ),
                          SlidableAction(
                            onPressed: (context) {
                              state.weightEntity.remove(resultList[index]);
                              context.read<VitalsBloc>().add(
                                  DeleteWeightEvent(id: resultList[index].id!));
                              setState(() {});
                            },
                            backgroundColor:
                                const Color.fromRGBO(255, 55, 55, 100),
                            foregroundColor: Colors.white,
                            icon: Icons.delete,
                            spacing: 6,
                            label: 'delete'.tr(),
                          ),
                        ],
                      ),
                      child: Padding(
                        padding: EdgeInsets.symmetric(
                            horizontal: width * 0.06, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                              height: 40,
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Image.asset(AppImages.weightNew),
                                  const SizedBox(
                                    width: 8,
                                  ),
                                  RichText(
                                    text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text:
                                              '${resultList[index].unit == 'kg' ? resultList[index].valueKg.toString() : resultList[index].valueLb.toString()} ',
                                          style: GoogleFonts.inter(
                                            fontSize: 19,
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                          ),
                                        ),
                                        TextSpan(
                                          text: resultList[index]
                                              .unit
                                              .toLowerCase(),
                                          style: GoogleFonts.inter(
                                              fontSize: 16,
                                              color: Colors.grey,
                                              fontWeight: FontWeight
                                                  .w400), // Set the font size to 15 for the unit variable
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Text(
                              DateFormat.yMMMd()
                                  .format(resultList[index].createdAt),
                              style: GoogleFonts.inter(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black26),
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: width * 0.06),
                      child: const Divider(
                        thickness: 0.1,
                        color: Colors.black38,
                      ),
                    ),
                  ],
                );
              });
        } else {
          return Center(child: Text('noData'.tr()));
        }
      },
    );
  }
}
