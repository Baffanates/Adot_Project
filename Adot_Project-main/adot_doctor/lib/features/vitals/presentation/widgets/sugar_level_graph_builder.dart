import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/graph_shimmer.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/paint_graph.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SugarLevelGraphBuilder extends StatelessWidget {
  const SugarLevelGraphBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SugarLevelGraphBloc, SugarLevelGraphState>(
      builder: (context, state) {
        if (state is SugarLevelGraphLoadingState) {
          return ShimmerLoadingWidget();
        }

        if (state is SugarLevelGraphSuccessState) {
          return PaintGraphWidget(
              maxp: 40, minp: 160, title: 'sugar(mg/dL)', points: state.graphs);
        }
        if (state is SugarLevelGraphErrorState) {}

        return Container();
      },
    );
    ;
  }
}
