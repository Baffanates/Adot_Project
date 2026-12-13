// ignore_for_file: prefer_const_constructors

import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/shimmers/custom_shimmer.dart';
import 'package:adot_doctor/features/vitals/domain/entity/weightEntity.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/vitals_listing_card.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/vitals_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class VitalsPage extends StatefulWidget {
  final onBackPress;
  final String patientId;
  VitalsPage({required this.patientId, required this.onBackPress, super.key});

  @override
  State<VitalsPage> createState() => _VitalsPageState();
}

class _VitalsPageState extends State<VitalsPage> {
  @override
  void initState() {
    super.initState();
  }

  void _onRefresh() {
    context
        .read<WeightListingBloc>()
        .add(GetWeightListingEvent(patientId: widget.patientId));
    context.read<WeightGraphListingBloc>().add(GetWeightGraphListingEvent(
        patientId: widget.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
    context
        .read<SugarLevelListingBloc>()
        .add(GetSugarLevelListingEvent(patientId: widget.patientId));

    context.read<SugarLevelGraphBloc>().add(GetSugarLevelGraphEvent(
        patientId: widget.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
    context
        .read<BloodPressureListingBloc>()
        .add(GetBloodPressureListingEvent(patientId: widget.patientId));
    context.read<BloodPressureGraphBloc>().add(GetBloodPressureGraphEvent(
        patientId: widget.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        _onRefresh();
      },
      child: Scaffold(
        // backgroundColor: Colors.white,
        body: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              Row(
                children: [
                  IconButton(
                      onPressed: widget.onBackPress,
                      icon: Icon(Icons.arrow_back)),
                  Text('Vital Signs', style: CustomTextStyle.titleBlack)
                ],
              ),
              SizedBox(
                height: 20,
              ),
              BlocBuilder<WeightListingBloc, WeightListingState>(
                builder: (context, state) {
                  if (state is WeightListingLoadingState) {
                    return CustomShimmer(
                      height: 100,
                      width: double.infinity,
                      borderRadius: 16,
                    );
                  }
                  if (state is WeightListingErrorState) {
                    return VitalsListingCard(
                        title: 'Weight',
                        status: 'Normal',
                        value: state.errorMessage,
                        date: "",
                        icon: AppImages.weightIcon,
                        onpressed: () {});
                  }
                  if (state is WeightListingSuccessState) {
                    if (state.weightList.isEmpty) {
                      return VitalsListingCard(
                          title: 'Weight',
                          status: 'Normal',
                          value: 'No records found',
                          date: "",
                          icon: AppImages.weightIcon,
                          onpressed: () {});
                    } else {
                      WeightEntity weight =
                          state.weightList[state.weightList.length - 1];
                      return VitalsListingCard(
                        title: 'Weight',
                        status: weight.flag!,
                        value:
                            '${weight.unit == 'kg' ? weight.valueKg.toString() + ' kg' : weight.valueLb.toString() + ' lb'} ',
                        date: DateFormat.yMMMd().format(weight.updatedAt!),
                        icon: AppImages.weightIcon,
                        onpressed: () {
                          showModalBottomSheet(
                              // isDismissible: false,
                              constraints: BoxConstraints(
                                  maxHeight:
                                      MediaQuery.of(context).size.height *
                                          (0.85)),
                              isScrollControlled: true,
                              showDragHandle: true,
                              enableDrag: true,
                              context: context,
                              backgroundColor: Colors.white,
                              elevation: 0,
                              useSafeArea: true,
                              builder: (context) {
                                return VitalsModal(
                                  patientId: widget.patientId,
                                  lastYear: state.weightList[0].updatedAt!.year,
                                  lastMonth:
                                      state.weightList[0].updatedAt!.month,
                                  title: 'Weight',
                                );
                              });
                        },
                      );
                    }
                  }
                  return Container();
                },
              ),
              SizedBox(height: 20),
              BlocBuilder<BloodPressureListingBloc, BloodPressureListingState>(
                builder: (context, state) {
                  if (state is BloodPressureListingLoadingState) {
                    return CustomShimmer(
                      height: 100,
                      width: double.infinity,
                      borderRadius: 16,
                    );
                  }
                  if (state is BloodPressureListingErrorState) {
                    return VitalsListingCard(
                        title: 'Blood Pressure',
                        status: 'Normal',
                        value: state.errorMessage,
                        date: "",
                        icon: AppImages.bloodPressureIcon,
                        onpressed: () {});
                  }
                  if (state is BloodPressureListingSuccessState) {
                    if (state.bloodPressureEntities.isEmpty) {
                      return VitalsListingCard(
                          title: 'Blood Pressure',
                          status: 'Normal',
                          value: 'No records found',
                          date: "",
                          icon: AppImages.bloodPressureIcon,
                          onpressed: () {});
                    }
                    return VitalsListingCard(
                      title: 'Blood Pressure',
                      status: 'Normal',
                      value:
                          '${state.bloodPressureEntities[0].systolic} / ${state.bloodPressureEntities[0].diastolic} mmHg',
                      date: DateFormat.yMMMd()
                          .format(state.bloodPressureEntities[0].updatedAt!),
                      icon: AppImages.bloodPressureIcon,
                      onpressed: () {
                        showModalBottomSheet(
                            // isDismissible: false,
                            constraints: BoxConstraints(
                                maxHeight: MediaQuery.of(context).size.height *
                                    (0.85)),
                            isScrollControlled: true,
                            showDragHandle: true,
                            enableDrag: true,
                            context: context,
                            backgroundColor: Colors.white,
                            elevation: 0,
                            useSafeArea: true,
                            builder: (context) {
                              return VitalsModal(
                                patientId: widget.patientId,
                                title: 'Blood Pressure',
                                lastYear: state
                                    .bloodPressureEntities[0].updatedAt!.year,
                                lastMonth: state
                                    .bloodPressureEntities[0].updatedAt!.month,
                              );
                            });
                      },
                    );
                  }
                  return Container();
                },
              ),
              SizedBox(height: 20),
              BlocBuilder<SugarLevelListingBloc, SugarLevelListingState>(
                builder: (context, state) {
                  if (state is SugarLevelListingLoadingState) {
                    return CustomShimmer(
                        height: 100, width: double.infinity, borderRadius: 16);
                  }
                  if (state is SugarLevelListingErrorState) {
                    return VitalsListingCard(
                        title: 'Sugar Level',
                        status: 'Normal',
                        value: state.errorMessage,
                        date: "",
                        icon: AppImages.sugarIcon,
                        onpressed: () {});
                  }
                  if (state is SugarLevelListingSuccessState) {
                    if (state.sugarLevelEntities.isEmpty) {
                      return VitalsListingCard(
                          title: 'Sugar Level',
                          status: 'Normal',
                          value: 'No records found',
                          date: "",
                          icon: AppImages.sugarIcon,
                          onpressed: () {});
                    }
                    final sugarLevel = state.sugarLevelEntities[
                        state.sugarLevelEntities.length - 1];
                    return VitalsListingCard(
                      title: 'Sugar Level',
                      status: sugarLevel.flag!,
                      value: '${sugarLevel.value} mg/dl',
                      date: DateFormat.yMMMd().format(sugarLevel.updatedAt!),
                      icon: AppImages.sugarIcon,
                      onpressed: () {
                        showModalBottomSheet(
                            // isDismissible: false,
                            constraints: BoxConstraints(
                                maxHeight: MediaQuery.of(context).size.height *
                                    (0.85)),
                            isScrollControlled: true,
                            showDragHandle: true,
                            enableDrag: true,
                            context: context,
                            backgroundColor: Colors.white,
                            elevation: 0,
                            useSafeArea: true,
                            builder: (context) {
                              return VitalsModal(
                                patientId: widget.patientId,
                                title: 'Sugar Level',
                                lastMonth: state
                                    .sugarLevelEntities[0].updatedAt!.month,
                                lastYear:
                                    state.sugarLevelEntities[0].updatedAt!.year,
                              );
                            });
                      },
                    );
                  }
                  return Container();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
