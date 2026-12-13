import 'dart:async';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/bloc/did_you_know_previous_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/did_you_know_first/did_you_know_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/pregnancy_data/pregnancy_data_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/bloc/todays_insight_homepage/todays_insight_homepage_bloc.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/chat_floating_button_widget.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/danger_sign_dialog.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/pregnancy_info_widget.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/today-insights-section.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/tools-section.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_mobile/features/quiz/presentation/bloc/quiz_category/quiz_category_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomePage extends StatefulWidget {
  HomePage({super.key, required this.goToSettings});
  VoidCallback goToSettings;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  @override
  void initState() {
    context.read<NewNotificationBloc>().add(GetNotificationNumber());
    super.initState();
    if (UserSimplePrefernce.getFirstDay() == null) {
      UserSimplePrefernce.setFirstDay(DateTime.now().toIso8601String());
      UserSimplePrefernce.setLastDangerSignSubmit(
          DateTime.now().toIso8601String());
    } else if (UserSimplePrefernce.getLastDangerSignSubmit() != null &&
        DateTime.now()
                .difference(DateTime.parse(
                    UserSimplePrefernce.getLastDangerSignSubmit()!))
                .inDays <
            7) {
    } else {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        showGeneralDialog(
            context: context,
            pageBuilder: (BuildContext buildContext, Animation animation,
                Animation secondaryAnimation) {
              return DangerSignDialog();
            });
      });
    }
  }

  @override
  void dispose() {
    super.dispose();
  }

  Future<void> _onRefresh() async {
    context.read<PregnancyDataBloc>().add(GetPregnancyDataEvent());
    context.read<TodaysInsightHomepageBloc>().add(GetTodaysInsightHomepage());
    context.read<QuizCategoryBloc>().add(GetQuizCategoryEvent());
    context.read<DidYouKnowBloc>().add(DidYouKnowEventLoad());
    context.read<DidYouKnowPreviousBloc>().add(DidYouKnowEventByCurrentDay());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: ThemeColors.backgroundColor,
      floatingActionButton: const ChatFloatingButtonWidget(),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        child: SingleChildScrollView(
          child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: <Widget>[
                PregnancyInfoWidget(
                  goToSettings: widget.goToSettings,
                ),
                TodayInsightsSection(),
                SizedBox(
                  height: 10,
                ),
                ToolsSection(),
              ]),
        ),
      ),
    );
  }
}
