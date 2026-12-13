import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/widgets/custom_image_widget.dart';
import 'package:adot_mobile/features/insight/domain/entities/topic_entity.dart';
import 'package:adot_mobile/features/insight/presentation/extras/insight_route_extra.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class Topic extends StatelessWidget {
  const Topic({
    super.key,
    required this.topicEntity,
    this.index,
  });
  final TopicEntity topicEntity;
  final int? index;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height * 0.3;
    var width = MediaQuery.of(context).size.width * 0.45;
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 5, horizontal: 12),
      child: GestureDetector(
        onTap: () {
          context.push(
            RouteNames.insightsRoute,
            extra: InsightRouteExtra(
              topicId: topicEntity.id,
              topicName: topicEntity.title,
            ),
          );
        },
        child: Stack(
          children: <Widget>[
            CustomImageWidget(
                imageUrl: topicEntity.thumbnailImage,
                height: height,
                width: width),
            Positioned(
              bottom: 15,
              left: width * 0.1,
              child: Container(
                padding: EdgeInsets.all(6),
                width: width * 0.8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: Colors.black.withOpacity(0.4),
                  border: Border.all(
                      color: const Color.fromRGBO(255, 223, 234, 100),
                      width: 4),
                ),
                child: Text(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  index == null
                      ? topicEntity.title
                      : '$index. ${topicEntity.title}',
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            Positioned(
              top: 2,
              right: 2,
              child: Padding(
                padding: const EdgeInsets.all(5.0),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.black.withOpacity(0.4),
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(3.0),
                        child: CircularProgressIndicator(
                          backgroundColor: ThemeColors.primary.withOpacity(0.3),
                          color: ThemeColors.primary,
                          value: topicEntity.progress / 100,
                        ),
                      ),
                      Text(
                        '${topicEntity.progress}%',
                        style: GoogleFonts.inter(
                          fontSize: 10,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
