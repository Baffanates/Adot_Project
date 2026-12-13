import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class WeightListWidget extends StatelessWidget {
  const WeightListWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeightListingBloc, WeightListingState>(
      builder: (context, state) {
        if (state is WeightListingLoadingState) {}
        if (state is WeightListingErrorState) {}
        if (state is WeightListingSuccessState) {
          final weightList = state.weightList.reversed.toList();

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
                    itemCount: weightList.length,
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
                                ' ${weightList[index].unit == 'kg' ? weightList[index].valueKg.toString() + ' kg' : weightList[index].valueLb.toString() + ' lb'} ',
                                style: CustomTextStyle.titleBlack2,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                DateFormat.yMMMd().format(DateTime.parse(
                                    weightList[index].updatedAt.toString())),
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
