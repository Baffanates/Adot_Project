import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/pages/all_insights.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_category.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DiscoverInsight extends StatefulWidget {
  const DiscoverInsight({super.key});

  @override
  State<DiscoverInsight> createState() => _DiscoverInsightState();
}

class _DiscoverInsightState extends State<DiscoverInsight> {
  @override
  void initState() {
    super.initState();
  }

  Shimmer _categoryLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 30,
            width: 100,
            margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Row(
            children: List.generate(
              2,
              (index) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Container(
                  height: width * 0.4,
                  width: width * 0.45,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _onRefresh() async {
    context
        .read<DiscoverInsightsBloc>()
        .add(DiscoverInsightsGetCategoriesEvent());
    context.read<RecentTopicsBloc>().add(LoadRecentTopicsEvent());
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return BlocListener<SingleInsightBloc, SingleInsightState>(
      listener: (context, state) {
        if (state is MarkAsReadSuccessState) {
          context
              .read<DiscoverInsightsBloc>()
              .add(DiscoverInsightsReloadCategoriesEvent());
          context.read<RecentTopicsBloc>().add(UpdateRecentTopicsEvent());
        }
      },
      child: BlocBuilder<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
        builder: (context, state) {
          if (state is AllSearchedInsightsLoaded ||
              state is AllSearchedInsightsLoadingFailed ||
              state is AllSearchedInsightsLoading) {
            return SingleChildScrollView(
              child: SizedBox(
                  height: height * 0.7,
                  width: width,
                  child: const AllInsights()),
            );
          }
          return RefreshIndicator(
            onRefresh: _onRefresh,
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: <Widget>[
                  BlocBuilder<RecentTopicsBloc, RecentTopicsState>(
                      builder: (context, state) {
                    if (state is RecentTopicsLoaded) {
                      return Category(
                          categoryEntity: CategoryEntity(
                            rank: 0,
                            title: "recentChannels".tr(),
                            topics: state.topics,
                          ));
                    } else if (state is RecentTopicsLoading) {
                      return Center(child: _categoryLoadingShimmer());
                    }
                    return Container();
                  }),
                  BlocBuilder<DiscoverInsightsBloc, DiscoverInsightsBlocState>(
                      builder: (context, state) {
                    if (state is DiscoverInsightsCategoriesLoaded) {
                      return SizedBox(
                        child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            shrinkWrap: true,
                            itemCount: state.categoryEntity.length,
                            itemBuilder: (context, index) {
                              return Category(
                                  categoryEntity: state.categoryEntity[index],
                                  index: index + 1);
                            }),
                      );
                    } else if (state is DiscoverInsightsBlocInitial) {
                      return Column(
                        children: [
                          ...List.generate(
                              2, (index) => _categoryLoadingShimmer()),
                        ],
                      );
                    } else {
                      return Padding(
                        padding: EdgeInsets.only(top: height * 0.2),
                        child: LoadingError(
                            txt: "loadingInsightsError".tr(),
                            height: 120,
                            width: 120),
                      );
                    }
                  })
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
