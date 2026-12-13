import 'package:adot_mobile/features/insight/domain/entities/category_entity.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/topic.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Category extends StatelessWidget {
  const Category({super.key, required this.categoryEntity, this.index});
  final CategoryEntity categoryEntity;
  final int? index;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.only(bottom: 5, top: 40, left: 14),
          child: Text(
            index == null
                ? categoryEntity.title
                : '${"section".tr()} $index: ${categoryEntity.title}',
            textAlign: TextAlign.left,
            style: GoogleFonts.inter(
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        SizedBox(
          height: height * 0.3,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categoryEntity.topics.length > 5
                ? 5
                : categoryEntity.topics.length,
            itemBuilder: (context, index) => Topic(
              index: this.index != null ? index + 1 : null,
              topicEntity: categoryEntity.topics[index],
            ),
          ),
        )
      ],
    );
  }
}
