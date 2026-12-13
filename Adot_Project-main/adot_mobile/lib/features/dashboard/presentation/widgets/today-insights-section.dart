import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/did_you_know_card.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/quiz_card.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/today-insight.dart';
import 'package:adot_mobile/features/insight/presentation/extras/single_insight_route_extra.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:google_fonts/google_fonts.dart';

class TodayInsightsSection extends StatefulWidget {
  const TodayInsightsSection({super.key});

  @override
  State<TodayInsightsSection> createState() => _TodayInsightsSectionState();
}

class _TodayInsightsSectionState extends State<TodayInsightsSection> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  Shimmer _todaysInsightLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 40,
            width: width * 0.4,
            margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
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

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return BlocBuilder<TodaysInsightHomepageBloc, TodaysInsightHomepageState>(
      builder: (context, state) {
        if (state is TodaysInsightHomepageLoaded) {
          return Container(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(left: 10.0),
                  child: Text(
                    "forYou".tr(),
                    style: GoogleFonts.inter(
                        fontSize: 24, fontWeight: FontWeight.w600),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                SizedBox(
                  height: height * 0.26,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      DidYouKnowCard(),
                      QuizCard(),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: state.insights.length > 3
                            ? 3
                            : state.insights.length,
                        itemBuilder: (builder, index) {
                          return GestureDetector(
                              onTap: () {
                                context.push(RouteNames.singleInsightRoute,
                                    extra: SingleInsightRouteExtra(
                                        state.insights[index].id));
                              },
                              child: TodayInsight(
                                  insightEntity: state.insights[index]));
                        },
                        scrollDirection: Axis.horizontal,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          );
        } else if (state is TodaysInsightHomepageLoadingFailed) {
          return const Center(
            child: Text(""),
          );
        } else {
          return Center(
            child: _todaysInsightLoadingShimmer(),
          );
        }
      },
    );
  }
}
