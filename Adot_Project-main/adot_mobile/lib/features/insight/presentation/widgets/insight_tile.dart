import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/presentation/extras/single_insight_route_extra.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable

class InsightTile extends StatelessWidget {
  String? topicId;
  InsightTile({super.key, required this.insight, this.topicId});

  InsightEntity insight;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Opacity(
      opacity: insight.isRead != null && insight.isRead! ? 0.6 : 1,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 8),
        child: GestureDetector(
          onTap: () {
            context.push(
              RouteNames.singleInsightRoute,
              extra: SingleInsightRouteExtra(insight.id, topicId: topicId),
            );
          },
          child: Row(
            children: [
              Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      CustomImageWidget(
                        height: height * 0.1,
                        width: width * 0.25,
                        imageUrl: insight.thumbnailImage,
                      ),
                      if (insight.isRead != null && insight.isRead!)
                        const Icon(
                          Icons.check_circle_rounded,
                          color: Colors.grey,
                          size: 40,
                          opticalSize: 1.5,
                        )
                    ],
                  )),
              Padding(
                padding: const EdgeInsets.only(left: 15),
                child: SizedBox(
                  width: width * 0.5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        insight.title,
                        style: GoogleFonts.inter(
                            fontSize: 17, fontWeight: FontWeight.bold),
                      ),
                      Text(
                        insight.content,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.inter(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color.fromRGBO(142, 142, 142, 1)),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
