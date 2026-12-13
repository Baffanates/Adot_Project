import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';

import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/extras/single_insight_route_extra.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_tile.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_mark_as_read_widget.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_mark_as_unread_widget.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_reviewed_by_widget.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import 'package:shimmer/shimmer.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:share_plus/share_plus.dart';

class SingleInsight extends StatefulWidget {
  SingleInsight({
    super.key,
    required this.extra,
  });

  SingleInsightRouteExtra extra;

  @override
  State<SingleInsight> createState() => _SingleInsightState();
}

class _SingleInsightState extends State<SingleInsight> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<SingleInsightBloc>().add(
          GetSingleInsightEvent(
            insightId: widget.extra.insightId,
          ),
        );
  }

  Shimmer _insightLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 30,
            width: width * 0.6,
            margin: const EdgeInsets.only(
                left: 10, right: 10, top: 100, bottom: 20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Row(children: [
            Container(
              height: 50,
              width: 50,
              margin: const EdgeInsets.symmetric(horizontal: 10),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
            Container(
              height: 20,
              width: width * 0.4,
              margin: const EdgeInsets.only(left: 10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ]),
          Container(
            height: width * 0.4,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          SizedBox(
            width: width * 0.05,
          ),
          Container(
            height: height * 0.5,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
        ],
      ),
    );
  }

  void dispose() {
    super.dispose();
    UserSimplePrefernce.setInsightIdForDeeplink('');
  }

  Future<void> _onRefresh() async {
    context.read<SingleInsightBloc>().add(
          GetSingleInsightEvent(
            insightId: widget.extra.insightId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    void markAsRead() {
      context.read<SingleInsightBloc>().add(MarkAsReadInsightEvent(
            insightId: widget.extra.insightId,
          ));
    }

    var height = MediaQuery.of(context).size.height * 0.3;
    var width = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: BlocConsumer<SingleInsightBloc, SingleInsightState>(
        listener: (context, state) {},
        builder: (context, state) {
          if (state is SingleInsightLoaded) {
            return Scaffold(
              appBar: AppBar(
                scrolledUnderElevation: 0,
                actions: [
                  IconButton(
                    onPressed: () {
                      Share.share(
                          'check out this insight: https://adot.life/mobileShare/${widget.extra.insightId}',
                          subject: '${state.title}');
                    },
                    icon: Icon(Icons.share),
                  ),
                  IconButton(
                      onPressed: () {
                        context
                            .read<SingleInsightBloc>()
                            .add(SaveSingleInsightEvent(
                              insightId: widget.extra.insightId,
                            ));
                      },
                      icon: Icon(state.isSaved
                          ? Icons.bookmark
                          : Icons.bookmark_border)),
                ],
                centerTitle: true,
                leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      UserSimplePrefernce.setInsightIdForDeeplink('');
                      context.canPop()
                          ? context.pop()
                          : context.go(RouteNames.homePageRoute);
                    }),
                title: Text('insight'.tr()),
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(
                  vertical: 10.0,
                  horizontal: 20,
                ),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        state.title,
                        style: GoogleFonts.inter(
                            fontSize: 20, fontWeight: FontWeight.bold),
                      ),
                      ReviewedByWidget(),
                      CustomImageWidget(
                        imageUrl: state.thumbnailImage,
                        width: width,
                        height: height,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        state.content,
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      Text(
                        "disclaimer".tr(),
                        style: GoogleFonts.inter(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(
                        height: 30,
                        child: Divider(),
                      ),
                      state.isRead
                          ? MarkAsUnReadWidget(markAsRead: markAsRead)
                          : MarkAsReadWidget(markAsRead: markAsRead),
                      ListView.builder(
                        physics: const NeverScrollableScrollPhysics(),
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return InsightTile(
                            insight: state.nextInsights[index],
                          );
                        },
                        itemCount: state.nextInsights.length,
                      ),
                    ],
                  ),
                ),
              ),
            );
          } else if (state is SingleInsightLoadingFailed) {
            return Scaffold(
              appBar: AppBar(
                leading: TextButton(
                  onPressed: () => context.pop(),
                  child: const Icon(
                    Icons.arrow_back,
                    color: Colors.black,
                  ),
                ),
              ),
              body: LoadingError(
                  txt: "loadingInsightsError".tr(), height: 120, width: 120),
            );
          } else {
            return Scaffold(
              body: _insightLoadingShimmer(),
            );
          }
        },
      ),
    );
  }
}
