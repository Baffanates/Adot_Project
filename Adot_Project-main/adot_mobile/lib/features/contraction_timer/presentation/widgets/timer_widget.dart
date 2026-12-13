import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/contractions/contractions_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class TimerWidget extends StatelessWidget {
  final double width;

  const TimerWidget({Key? key, required this.width}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      child: BlocBuilder<ContractionsBloc, ContractionsState>(
        builder: (context, state) {
          if (state is ContractionsLoaded) {
            return _buildTimerText(state.globalTimer);
          }
          return _buildTimerText(0);
        },
      ),
    );
  }

  Widget _buildTimerText(int globalTimer) {
    final formattedTime = globalTimer < 0
        ? "00:00"
        : DateFormat('mm:ss').format(
            DateTime.utc(0, 0, 0, 0, 0, globalTimer),
          );

    return Text(
      formattedTime,
      style: GoogleFonts.inter(
        color: ThemeColors.primary,
        fontWeight: FontWeight.w400,
        fontSize: 25,
      ),
    );
  }
}
