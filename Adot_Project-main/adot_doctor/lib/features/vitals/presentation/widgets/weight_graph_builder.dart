import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/graph_shimmer.dart';
import 'package:adot_doctor/features/vitals/presentation/widgets/paint_graph.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class WeightGraphBuilder extends StatefulWidget {
  const WeightGraphBuilder({super.key});

  @override
  State<WeightGraphBuilder> createState() => _WeightGraphBuilderState();
}

class _WeightGraphBuilderState extends State<WeightGraphBuilder> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WeightGraphListingBloc, WeightGraphListingState>(
      builder: (context, state) {
        if (state is WeightGraphListingLoadingState) {
          return ShimmerLoadingWidget();
        }
        if (state is WeightGraphListingSuccessState) {
          return PaintGraphWidget(
              maxp: 40, minp: 160, title: 'Weight(Kg)', points: state.graphs);
        }
        if (state is WeightGraphListingErrorState) {
          return Center(
            child: Text(state.errorMessage),
          );
        }

        return Container();
      },
    );
  }
}
