import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/blood_pressure_graph_builder.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/blood_pressure_listing_widget.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/month_picker_for_graph.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/sugar_level_graph_builder.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/sugar_level_listing.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/weight_graph_builder.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/weight_list.widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VitalsModal extends StatelessWidget {
  final String title;
  final String patientId;
  final int lastYear;
  final int lastMonth;
  VitalsModal(
      {required this.lastYear,
      required this.lastMonth,
      required this.title,
      required this.patientId,
      super.key});

  @override
  Widget build(BuildContext context) {
    // bool showMore = false;
    return StatefulBuilder(builder: (context, setState) {
      return Container(
        padding: EdgeInsets.symmetric(horizontal: 16),
        color: Colors.white,
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: CustomTextStyle.titleBlack,
              ),
              SizedBox(
                height: 20,
              ),
              MonthPickerForGraph(
                lastYear: lastYear,
                lastMonth: lastMonth,
                onMonthSelected: title == 'Weight'
                    ? ({required month, required year}) => context
                        .read<WeightGraphListingBloc>()
                        .add(GetWeightGraphListingEvent(
                            patientId: patientId, year: year, month: month))
                    : title == 'Blood Pressure'
                        ? ({required month, required year}) => context
                            .read<BloodPressureGraphBloc>()
                            .add(GetBloodPressureGraphEvent(
                                patientId: patientId, year: year, month: month))
                        : ({required month, required year}) => context
                            .read<SugarLevelGraphBloc>()
                            .add(GetSugarLevelGraphEvent(
                                patientId: patientId,
                                year: year,
                                month: month)),
              ),
              title == 'Weight'
                  ? WeightGraphBuilder()
                  : title == 'Blood Pressure'
                      ? BloodPressureGraphBuilder()
                      : title == 'Sugar Level'
                          ? SugarLevelGraphBuilder()
                          : Container(),
              SizedBox(
                height: 20,
              ),
              title == 'Weight'
                  ? WeightListWidget()
                  : title == 'Blood Pressure'
                      ? BloodPressureListingWidget()
                      : title == 'Sugar Level'
                          ? SugarLevelListing()
                          : Container()
            ],
          ),
        ),
      );
    });
  }
}
