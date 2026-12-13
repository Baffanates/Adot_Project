import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_tile.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_query_not_found.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shimmer/shimmer.dart';

class SavedInsights extends StatefulWidget {
  const SavedInsights({super.key});

  @override
  State<SavedInsights> createState() => _SavedInsightsState();
}

class _SavedInsightsState extends State<SavedInsights> {
  @override
  void initState() {
    super.initState();
  }

  Shimmer _saveInsightsLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: width * 0.3,
                width: width * 0.3,
                margin: const EdgeInsets.symmetric(vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
              SizedBox(
                width: width * 0.05,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 30,
                    width: width * 0.6,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  Container(
                    height: 30,
                    width: width * 0.5,
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                ],
              )
            ],
          ),
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    context.read<SavedInsightsBloc>().add(GetSavedInsightsEvent());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: BlocConsumer<SavedInsightsBloc, SavedInisightsState>(
            listener: (context, state) {},
            builder: (context, state) {
              if (state is SavedInsightsLoading) {
                return Column(
                  children: [
                    _saveInsightsLoadingShimmer(),
                    _saveInsightsLoadingShimmer(),
                    _saveInsightsLoadingShimmer(),
                  ],
                );
              } else if (state is SavedInsightsLoaded) {
                if (state.topics.isEmpty) {
                  return state.isSearch
                      ? const QueryNotFound()
                      : EmptyListWatermark(text: "noSavedInsights".tr());
                }

                return ListView.builder(
                  physics: const AlwaysScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return InsightTile(
                      insight: state.topics[index],
                    );
                  },
                  itemCount: state.topics.length,
                );
              } else {
                return EmptyListWatermark(text: "noSavedInsights".tr());
              }
            },
          ),
        ),
      ),
    );
  }
}
