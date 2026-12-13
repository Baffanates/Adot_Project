import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class BloodPressureListingWidget extends StatelessWidget {
  const BloodPressureListingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BloodPressureListingBloc, BloodPressureListingState>(
      builder: (context, state) {
        if (state is BloodPressureListingLoadingState) {}
        if (state is BloodPressureListingErrorState) {}
        if (state is BloodPressureListingSuccessState) {
          final bloodPressures = state.bloodPressureEntities.reversed.toList();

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
                    itemCount: bloodPressures.length,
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
                                '${bloodPressures[index].systolic} / ${bloodPressures[index].diastolic} mmHg',
                                style: CustomTextStyle.titleBlack2,
                              ),
                              SizedBox(
                                width: 20,
                              ),
                              Text(
                                DateFormat.yMMMd().format(DateTime.parse(
                                    bloodPressures[index]
                                        .updatedAt
                                        .toString())),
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
    ;
  }
}
