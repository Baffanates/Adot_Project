import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/widgets/empty_list_watermark.dart';
import 'package:adot_doctor/features/contraction_timer/domain/usecases/get_contraction_timers_usecase.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/widgets/contraction_session_widget.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class ContractionTimer extends StatefulWidget {
  final onbackPressed;
  const ContractionTimer({required this.onbackPressed, super.key});

  @override
  State<ContractionTimer> createState() => _ContractionTimerState();
}

class _ContractionTimerState extends State<ContractionTimer> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => widget.onbackPressed(),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "Contractions",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            BlocBuilder<GetContractionTimersBloc, GetContractionTimersState>(
              builder: (context, state) {
                if (state is GetContractionTimersLoaded) {
                  if (state.contractionSessions.isEmpty) {
                    return EmptyListWatermark(text: 'No Contractions Found');
                  }
                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: state.contractionSessions.length,
                      itemBuilder: (context, index) {
                        return ContractionSessionWidget(
                          index: index + 1,
                          contractionSessionEntity:
                              state.contractionSessions[index],
                        );
                      },
                    ),
                  );
                }
                if (state is GetContractionTimersLoadingFailed) {
                  return Center(
                    child: Text(state.errorMessage),
                  );
                } else {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
