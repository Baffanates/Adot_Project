import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/format_duration.dart';
import 'package:adot_mobile/features/authentication/presentation/widgets/authentication_button_widget.dart';
import 'package:adot_mobile/features/contraction_timer/domain/entities/contraction_timer_entity.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/contraction_timer_widget.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/contraction_recorded_timer_widget.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/labor_signs.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/last_contraction_widget.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/timer_widget.dart';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'dart:async';
import 'package:google_fonts/google_fonts.dart';

import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

class ContractionTimerPage extends StatefulWidget {
  const ContractionTimerPage({super.key});

  @override
  _ContractionTimerPageState createState() => _ContractionTimerPageState();
}

class _ContractionTimerPageState extends State<ContractionTimerPage> {
  bool isRunning = false;
  int seconds = 0;
  int minutes = 0;
  late Timer timer;

  DateTime? startTime;

  void toggleState(List<ContractionTimerEntity> recordedTimers) {
    if (recordedTimers.isEmpty && isRunning == false) {
      context.read<ContractionsBloc>().add(StartContractionsTimerEvent());
    }
    setState(() {
      if (isRunning) {
        // Stop the timer
        isRunning = false;
        timer.cancel();

        if (startTime != null) {
          DateTime endTime =
              startTime!.add(Duration(minutes: minutes, seconds: seconds));
          recordedTimers.add(
              ContractionTimerEntity(startTime: startTime!, endTime: endTime));
        }

        // Reset the timer values
        seconds = 0;
        minutes = 0;
      } else {
        // Start the timer
        isRunning = true;
        startTime = DateTime.now();
        timer = Timer.periodic(const Duration(seconds: 1), (timer) {
          setState(() {
            seconds++;
            if (seconds == 60) {
              seconds = 0;
              minutes++;
            }
          });
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return BlocListener<ContractionsBloc, ContractionsState>(
      listener: (context, state) {
        if (state is ContractionsSaved) {
          context
              .read<GetContractionTimersBloc>()
              .add(GetContractionTimersEvent());
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text('success'.tr()),
              duration: const Duration(seconds: 2),
              backgroundColor: ThemeColors.primary,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          leading: TextButton(
            child: const Icon(Icons.arrow_back, color: Colors.black),
            onPressed: () => context.pop(),
          ),
          title: Text("contractionTimerTitle".tr()),
        ),
        body: BlocBuilder<ContractionsBloc, ContractionsState>(
          builder: (context, state) {
            if (state is ContractionsLoaded) {
              return SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      vertical: 20.0, horizontal: 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      BlocBuilder<GetContractionTimersBloc,
                          GetContractionTimersState>(
                        builder: (context, state) {
                          if (state is GetContractionTimersLoaded &&
                              state.contractionSessions.isNotEmpty) {
                            return GestureDetector(
                              onTap: () {
                                context
                                    .push(RouteNames.contractionTimerListRoute);
                              },
                              child: LastContractionWidget(
                                contractionSessionEntity:
                                    state.contractionSessions.last,
                                totalContractions:
                                    state.contractionSessions.length,
                              ),
                            );
                          }
                          return Container();
                        },
                      ),
                      Text(
                        formattedDuration(minutes, seconds),
                        style: GoogleFonts.inter(
                          color: ThemeColors.primary,
                          fontWeight: FontWeight.w400,
                          fontSize: 40,
                        ),
                      ),
                      Expanded(
                        child: ListView.builder(
                          shrinkWrap: true,
                          reverse: true,
                          itemCount: state.recordedTimers.length,
                          itemBuilder: (context, index) {
                            int i = state.recordedTimers.length - index - 1;
                            ContractionTimerEntity time =
                                state.recordedTimers[i];
                            Duration duration =
                                time.endTime.difference(time.startTime);
                            int minutes = duration.inMinutes;
                            int seconds = duration.inSeconds % 60;

                            String? diff;

                            if (i < state.recordedTimers.length - 1) {
                              ContractionTimerEntity nextTime =
                                  state.recordedTimers[i + 1];
                              Duration differenceDuration =
                                  nextTime.startTime.difference(time.endTime);
                              int durationMinutes =
                                  differenceDuration.inMinutes;
                              int durationSeconds =
                                  differenceDuration.inSeconds % 60;
                              diff = formattedDuration(
                                  durationMinutes, durationSeconds);
                            }

                            return Column(
                              children: [
                                RecordedTimerWidget(
                                  duration: formattedDuration(minutes, seconds),
                                ),
                                Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    if (diff != null)
                                      SizedBox(
                                        width: width * 0.12,
                                      ),
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                          vertical: 10),
                                      width: 1.5,
                                      height: 35,
                                      color: Colors.grey,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    if (diff != null)
                                      Text(
                                        diff,
                                        style: GoogleFonts.inter(
                                          fontSize: 18,
                                          color: Color(0xff4085EC),
                                        ),
                                      ),
                                  ],
                                )
                              ],
                            );
                          },
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const SizedBox(
                            width: 75,
                            child: TimerWidget(width: 75),
                          ),
                          ContractionTimerWidget(
                            toggleButton: () =>
                                toggleState(state.recordedTimers),
                            isRunning: isRunning,
                          ),
                          const SizedBox(
                            width: 75,
                          ),
                        ],
                      ),
                      const SizedBox(height: 15),
                      CustomButtonWidget(
                        buttonText: "laborSigns".tr(),
                        onPressed: () {
                          showGeneralDialog(
                              // barrierDismissible: true,
                              context: context,
                              pageBuilder: (BuildContext buildContext,
                                  Animation animation,
                                  Animation secondaryAnimation) {
                                return LaborSignDialog();
                              });
                        },
                      ),
                    ],
                  ),
                ),
              );
            }
            return Container();
          },
        ),
      ),
    );
  }

  @override
  void dispose() {
    super.dispose();
    timer.cancel();
  }

  @override
  void initState() {
    super.initState();
    // Initialize the timer when the widget is created.
    timer = Timer(const Duration(seconds: 0), () {});
    context.read<GetContractionTimersBloc>().add(GetContractionTimersEvent());
  }
}
