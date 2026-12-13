import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/graph_shimmer.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/paint_Bp_graph.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/paint_graph.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BloodPressureGraphBuilder extends StatelessWidget {
  const BloodPressureGraphBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<BloodPressureGraphBloc, BloodPressureGraphState>(
      builder: (context, state) {
        if (state is BloodPressureGraphLoading) {
          return ShimmerLoadingWidget();
        }
        if (state is BloodPressureGraphSuccessState) {
          return PaintGraphBpWidget(points: state.graph);
        }
        if (state is BloodPressureGraphErrorState) {}

        return Container();
      },
    );
    ;
  }
}
