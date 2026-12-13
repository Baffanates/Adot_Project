import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SugarLevelListing extends StatelessWidget {
  const SugarLevelListing({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SugarLevelListingBloc, SugarLevelListingState>(
      builder: (context, state) {
        if (state is SugarLevelListingLoadingState) {}
        if (state is SugarLevelListingErrorState) {}
        if (state is SugarLevelListingSuccessState) {
          final sugarList = state.sugarLevelEntities.reversed.toList();

          return Container(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'All Recorded Data',
                      style: CustomTextStyle.titleBlack,
                    ),
                  ],
                ),
                SizedBox(
                  height: 10,
                ),
                ListView.builder(
                    itemCount: sugarList.length,
                    physics: NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    itemBuilder: (context, index) {
                      return Column(
                        children: [
                          SizedBox(
                            height: 5,
                          ),
                          Row(
                            children: [
                              Text(
                                '${sugarList[index].value} mg/dl',
                                style: CustomTextStyle.titleBlack2,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                DateFormat.yMMMd().format(DateTime.parse(
                                    sugarList[index].updatedAt.toString())),
                                style: CustomTextStyle.bodyGray,
                              )
                            ],
                          ),
                          SizedBox(
                            height: 5,
                          ),
                          Divider(
                            thickness: 0.5,
                          )
                        ],
                      );
                    })
              ],
            ),
          );
        }
        return Container();
      },
    );
  }
}
