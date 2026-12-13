import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/recent_topics/recent_topics_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class LanguageDropdown extends StatefulWidget {
  @override
  _LanguageDropdownState createState() => _LanguageDropdownState();
}

class _LanguageDropdownState extends State<LanguageDropdown> {
  void fetchInsights() {
    context.read<TodaysInsightHomepageBloc>().add(GetTodaysInsightHomepage());
    context
        .read<DiscoverInsightsBloc>()
        .add(DiscoverInsightsGetCategoriesEvent());
    context.read<SavedInsightsBloc>().add(GetSavedInsightsEvent());
    context.read<TodaysInsightsBloc>().add(GetTodaysInsightsEvent());
    context.read<QuizCategoryBloc>().add(GetQuizCategoryEvent());
    context.read<RecentTopicsBloc>().add(LoadRecentTopicsEvent());
    context.read<DidYouKnowBloc>().add(DidYouKnowEventLoad());
    context.read<DidYouKnowPreviousBloc>().add(DidYouKnowEventByCurrentDay());
  }

  @override
  Widget build(BuildContext context) {
    String selectedLanguage = UserSimplePrefernce.getLanguage();
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "language".tr(),
          style: GoogleFonts.inter(fontSize: 18),
        ),
        DropdownButton<String>(
          value: selectedLanguage,
          onChanged: (String? newValue) {},
          items: supportedLocales.keys
              .map<DropdownMenuItem<String>>((String value) {
            return DropdownMenuItem<String>(
              onTap: () async {
                UserSimplePrefernce.setLanguage(value);
                await context.setLocale(supportedLocales[value]!);
                fetchInsights();
                setState(() {});
              },
              value: value,
              child: Text(
                value,
                style: GoogleFonts.inter(
                    fontSize: 18, fontWeight: FontWeight.normal),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
