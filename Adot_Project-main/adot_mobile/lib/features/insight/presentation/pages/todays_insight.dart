import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_query_not_found.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/todays_insight_tile.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class TodaysInsight extends StatefulWidget {
  const TodaysInsight({super.key});

  @override
  State<TodaysInsight> createState() => _TodaysInsightState();
}

class _TodaysInsightState extends State<TodaysInsight> {
  @override
  void initState() {
    super.initState();
  }

  // ignore: non_constant_identifier_names
  Shimmer _TodaysLoadingShimmer() {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: ListView.builder(
        physics: const AlwaysScrollableScrollPhysics(),
        itemCount: 3,
        itemBuilder: (context, index) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 150,
                width: double.infinity,
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              const SizedBox(height: 10),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 16),
                height: 30,
                width: MediaQuery.of(context).size.width * 0.3,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Future<void> _onRefresh() async {
    context.read<TodaysInsightsBloc>().add(GetTodaysInsightsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: RefreshIndicator(
      onRefresh: _onRefresh,
      child: BlocConsumer<TodaysInsightsBloc, TodaysInsightsState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is TodaysInsightssLoading) {
            return _TodaysLoadingShimmer();
          } else if (state is TodaysInsightssLoaded) {
            if (state.insights.isEmpty) {
              return (state.isSearch)
                  ? const QueryNotFound()
                  : EmptyListWatermark(text: "noInsights".tr());
            }

            return ListView.builder(
              physics: const AlwaysScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return TodaysInsightTile(
                  insight: state.insights[index],
                );
              },
              itemCount: state.insights.length,
            );
          } else {
            return EmptyListWatermark(text: "noInsights".tr());
          }
        },
      ),
    ));
  }
}
