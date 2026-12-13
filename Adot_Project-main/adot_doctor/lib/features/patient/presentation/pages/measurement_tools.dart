import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/info_column_widget.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/measurement_tool_card.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/sugar_level_listing.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class MeasurementToolsPage extends StatefulWidget {
  final vitalshowMorePressed;
  final kickshowMorePressed;
  final contractionshowMorePressed;
  final String patientId;

  const MeasurementToolsPage(
      {required this.vitalshowMorePressed,
      required this.kickshowMorePressed,
      required this.contractionshowMorePressed,
      required this.patientId,
      super.key});

  @override
  State<MeasurementToolsPage> createState() => _MeasurementToolsPageState();
}

class _MeasurementToolsPageState extends State<MeasurementToolsPage> {
  @override
  void initState() {
    // TODO: implement initState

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
    context
        .read<GetAllkicksBloc>()
        .add(GetAllKicksListEvent(GetKickListParam(widget.patientId)));
    context
        .read<GetContractionTimersBloc>()
        .add(GetContractionTimersEvent(ContractionParams(widget.patientId)));
  }

  @override
  Widget build(BuildContext context) {
    int diff = 3;
    return RefreshIndicator(
      onRefresh: () async {
        _onRefresh();
        print('refresh');
      },
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(),
        child: Column(
          children: [
            MeasurementToolCard(
                iconUrl: AppImages.bloodPressureIcon,
                toolName: 'Vitals Signs',
                date: '$diff days ago',
                measurementValues: [
                  BlocBuilder<BloodPressureListingBloc,
                      BloodPressureListingState>(
                    builder: (context, state) {
                      if (state is BloodPressureListingSuccessState) {
                        if (state.bloodPressureEntities.isEmpty) {
                          return InfoColumnWidget(
                              title: 'Blood Pressure', value: 'No data');
                        }
                        diff = (DateTime.now()
                            .difference(
                                state.bloodPressureEntities[0].updatedAt!)
                            .inDays);
                        return InfoColumnWidget(
                            title: 'Blood Pressure',
                            value:
                                '${state.bloodPressureEntities[0].systolic}/${state.bloodPressureEntities[0].diastolic} mmHg');
                      }
                      return InfoColumnWidget(
                          title: 'Blood Pressure', value: '---/-- mmHg');
                    },
                  ),
                  BlocBuilder<WeightListingBloc, WeightListingState>(
                    builder: (context, state) {
                      if (state is WeightListingSuccessState) {
                        if (state.weightList.isEmpty) {
                          return InfoColumnWidget(
                              title: 'Weight', value: 'No data');
                        }
                        return InfoColumnWidget(
                            title: 'Weight',
                            value: '${state.weightList[0].valueKg} Kg');
                      }
                      return InfoColumnWidget(title: 'Weight', value: '--Kg');
                    },
                  ),
                  BlocBuilder<SugarLevelListingBloc, SugarLevelListingState>(
                    builder: (context, state) {
                      if (state is SugarLevelListingSuccessState) {
                        if (state.sugarLevelEntities.isEmpty) {
                          return InfoColumnWidget(
                              title: 'Sugar Level', value: 'No data');
                        }
                        return InfoColumnWidget(
                            title: 'Sugar Level',
                            value:
                                '${state.sugarLevelEntities[0].value} mg/dL');
                      }
                      return InfoColumnWidget(
                          title: 'Sugar Level', value: '-- mg/dL');
                    },
                  )
                ],
                onSeeMore: widget.vitalshowMorePressed),
            SizedBox(
              height: 20,
            ),
            BlocBuilder<GetAllkicksBloc, GetAllkicksState>(
              builder: (context, state) {
                if (state is GetAllkicksSuccessState) {
                  if (state.kicks.isEmpty) {
                    return Container();
                  }
                  final kickList = state.kicks;
                  final kick = kickList[kickList.length - 1];
                  print(kickList);
                  return MeasurementToolCard(
                      iconUrl: AppImages.kick,
                      toolName: 'Kick Counter',
                      date:
                          '${DateTime.now().difference(kick.createdAt!).inDays} days ago',
                      measurementValues: [
                        InfoColumnWidget(
                            title: 'Kick Count', value: '${kick.count}'),
                        InfoColumnWidget(
                            title: 'Status', value: '${kick.flag}'),
                        InfoColumnWidget(
                            title: 'Date',
                            value: DateFormat.yMMMd().format(kick.createdAt!))
                      ],
                      onSeeMore: widget.kickshowMorePressed);
                }
                return MeasurementToolCard(
                    iconUrl: AppImages.kick,
                    toolName: 'Kick Counter',
                    date: '',
                    measurementValues: [
                      InfoColumnWidget(title: 'Kick Count', value: 'N/A'),
                      InfoColumnWidget(title: 'Status', value: 'N/A'),
                      InfoColumnWidget(title: 'Date', value: 'N/A')
                    ],
                    onSeeMore: widget.kickshowMorePressed);
              },
            ),
            SizedBox(
              height: 20,
            ),
            BlocBuilder<GetContractionTimersBloc, GetContractionTimersState>(
              builder: (context, state) {
                if (state is GetContractionTimersLoading) {}
                if (state is GetContractionTimersLoaded) {
                  if (state.contractionSessions.isEmpty) {
                    return MeasurementToolCard(
                        iconUrl: AppImages.contraction,
                        toolName: 'Contraction Timer',
                        date: '',
                        measurementValues: [
                          InfoColumnWidget(
                              title: 'Avg Duration', value: 'No data'),
                          InfoColumnWidget(title: 'Avg Freq', value: 'No data'),
                          InfoColumnWidget(title: 'Date', value: 'No data')
                        ],
                        onSeeMore: widget.contractionshowMorePressed);
                  }
                  final contractionSession = state.contractionSessions[0];

                  return MeasurementToolCard(
                      iconUrl: AppImages.contraction,
                      toolName: 'Contraction Timer',
                      date: "contractionSession.endTime!",
                      measurementValues: [
                        InfoColumnWidget(
                            title: 'Avg Duration',
                            value: '${contractionSession.averageDuration}'),
                        InfoColumnWidget(
                            title: 'Avg Freq',
                            value: '${contractionSession.averageFrequency}'),
                        InfoColumnWidget(
                            title: 'Date',
                            value:
                                '${DateFormat.yMMMd().format(contractionSession.endTime!)}')
                      ],
                      onSeeMore: widget.contractionshowMorePressed);
                }
                ;

                return MeasurementToolCard(
                    iconUrl: AppImages.contraction,
                    toolName: 'Contraction Timer',
                    date: '',
                    measurementValues: [
                      InfoColumnWidget(title: 'Avg Duration', value: 'N/A'),
                      InfoColumnWidget(title: 'Avg Freq', value: 'N/A'),
                      InfoColumnWidget(title: 'Date', value: 'N/A')
                    ],
                    onSeeMore: widget.contractionshowMorePressed);
              },
            ),
          ],
        ),
      ),
    );
  }
}
