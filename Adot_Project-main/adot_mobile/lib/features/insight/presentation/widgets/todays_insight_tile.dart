import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:adot_mobile/features/insight/domain/entities/insight_entity.dart';
import 'package:adot_mobile/features/insight/presentation/extras/single_insight_route_extra.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

/// A widget that displays a [InsightEntity]

class TodaysInsightTile extends StatelessWidget {
  TodaysInsightTile({
    super.key,
    required this.insight,
  });

  InsightEntity insight;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height * 0.3;
    var width = MediaQuery.of(context).size.width;
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 15,
      ),
      child: GestureDetector(
        onTap: () {
          context.push(RouteNames.singleInsightRoute,
              extra: SingleInsightRouteExtra(insight.id));
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageWidget(
              imageUrl: insight.thumbnailImage,
              width: width,
              height: height,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              insight.title,
              style: GoogleFonts.inter(
                fontWeight: FontWeight.bold,
                fontSize: 20,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
          ],
        ),
      ),
    );
  }
}
