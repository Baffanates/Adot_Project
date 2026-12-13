import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/chat_floating_button_widget.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/insights/insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/extras/insight_route_extra.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/insight_tile.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/topic_progress_bar.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class Insights extends StatefulWidget {
  Insights({
    super.key,
    required this.extra,
  });

  InsightRouteExtra extra;

  @override
  State<Insights> createState() => _InsightsState();
}

class _InsightsState extends State<Insights> {
  @override
  void initState() {
    super.initState();
    context.read<InsightsBloc>().add(
          GetInsightsEvent(
            topicId: widget.extra.topicId,
          ),
        );
  }

  Widget _topicInsightsLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        children: [
          Container(
            height: 20,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Container(
            height: height * 0.3,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
          Container(
            height: height * 0.2,
            width: double.infinity,
            margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
          ),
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
                    width: width * 0.5,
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
    context.read<InsightsBloc>().add(
          GetInsightsEvent(
            topicId: widget.extra.topicId,
          ),
        );
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

    return BlocListener<SingleInsightBloc, SingleInsightState>(
      listener: (context, state) {
        print(state is MarkAsReadSuccessState);
        if (state is MarkAsReadSuccessState) {
          context
              .read<InsightsBloc>()
              .add(ReloadInsightsEvent(topicId: widget.extra.topicId));
        }
      },
      child: Scaffold(
        backgroundColor: ThemeColors.backgroundColor,
        appBar: AppBar(
          scrolledUnderElevation: 0,
          centerTitle: true,
          toolbarHeight: 90,
          leading: TextButton(
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
            ),
            onPressed: () => context.pop(),
          ),
          title: Text(
            widget.extra.topicName,
            maxLines: 3,
          ),
        ),
        body: RefreshIndicator(
          onRefresh: _onRefresh,
          child: SafeArea(
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: BlocBuilder<InsightsBloc, InsightsState>(
                builder: (context, state) {
                  if (state is InsightsLoading) {
                    return _topicInsightsLoadingShimmer();
                  } else if (state is InsightsLoaded) {
                    return Column(children: [
                      TopicProgressBar(progress: state.topic.progress),
                      Padding(
                          padding:
                              EdgeInsets.symmetric(horizontal: width * 0.05),
                          child: CustomImageWidget(
                            height: height * 0.3,
                            width: width,
                            imageUrl: state.topic.thumbnailImage,
                          )),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Divider(
                          thickness: 0.07,
                          color: Colors.black12,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.symmetric(
                            vertical: 8, horizontal: width * 0.08),
                        child: Text(
                          state.topic.description,
                          textAlign: TextAlign.justify,
                          style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16),
                        child: Divider(
                          thickness: 0.1,
                          color: Colors.black12,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10.0),
                        child: ListView.builder(
                            physics: const NeverScrollableScrollPhysics(),
                            itemCount: state.topic.insights!.length,
                            shrinkWrap: true,
                            itemBuilder: (context, index) {
                              return InsightTile(
                                insight: state.topic.insights![index],
                                topicId: state.topic.id,
                              );
                            }),
                      )
                    ]);
                  } else {
                    return Column(
                      children: [
                        LoadingError(
                            txt: "loadingInsightsError".tr(),
                            height: 120,
                            width: 120),
                      ],
                    );
                  }
                },
              ),
            ),
          ),
        ),
        floatingActionButton: const ChatFloatingButtonWidget(),
      ),
    );
  }
}
