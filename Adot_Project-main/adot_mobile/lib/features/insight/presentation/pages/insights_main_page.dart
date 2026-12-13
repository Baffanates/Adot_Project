import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/dashboard/presentation/widgets/chat_floating_button_widget.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/discover_insights_bloc/discover_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/saved_insights/saved_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/single_insight/single_insight_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/bloc/todays_insights/todays_insights_bloc.dart';
import 'package:adot_mobile/features/insight/presentation/pages/todays_insight.dart';
import 'package:adot_mobile/features/insight/presentation/pages/discover_insight.dart';
import 'package:adot_mobile/features/insight/presentation/pages/saved_insights.dart';
import 'package:adot_mobile/features/insight/presentation/widgets/search_field.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class InsightsMainPage extends StatefulWidget {
  const InsightsMainPage({super.key});

  @override
  State<InsightsMainPage> createState() => _InsightsMainPageState();
}

class _InsightsMainPageState extends State<InsightsMainPage> {
  int _currentPageIndex = 0;
  final PageController _pageController = PageController();
  final TextEditingController _savedTextController = TextEditingController();
  final TextEditingController _todaysTextController = TextEditingController();
  final TextEditingController _allInsightsTextController =
      TextEditingController();

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List<Widget> pages = [
      const DiscoverInsight(),
      const SavedInsights(),
      const TodaysInsight(),
    ];

    return BlocListener<SingleInsightBloc, SingleInsightState>(
      listener: (context, state) {
        if (state is MarkAsSavedSuccessState) {
          context.read<SavedInsightsBloc>().add(GetSavedInsightsEvent());
        }
      },
      child: Scaffold(
        appBar: AppBar(
          toolbarHeight: 80,
          title: Text('insights'.tr()),
          centerTitle: true,
        ),
        body: Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Column(
                children: [
                  if (_currentPageIndex == 0)
                    SearchField(
                      textController: _allInsightsTextController,
                      onChanged: (e) {
                        if (e == '') {
                          context
                              .read<DiscoverInsightsBloc>()
                              .add(DiscoverInsightsGetCategoriesEvent());
                        } else {
                          context
                              .read<DiscoverInsightsBloc>()
                              .add(GetAllSearchedInsightsEvent(searchQuery: e));
                        }
                      },
                    ),
                  if (_currentPageIndex == 1)
                    SearchField(
                      textController: _savedTextController,
                      onChanged: (e) {
                        setState(() {});
                        if (e == '') {
                          context
                              .read<SavedInsightsBloc>()
                              .add(GetSavedInsightsEvent());
                        } else {
                          context.read<SavedInsightsBloc>().add(
                              GetSearchedSavedInsightsEvent(searchQuery: e));
                        }
                      },
                    ),
                  if (_currentPageIndex == 2)
                    SearchField(
                      textController: _todaysTextController,
                      onChanged: (e) {
                        if (e == '') {
                          context
                              .read<TodaysInsightsBloc>()
                              .add(GetTodaysInsightsEvent());
                        } else {
                          context.read<TodaysInsightsBloc>().add(
                              GetTodaysSearchedInsightsEvent(searchQuery: e));
                        }
                      },
                    ),
                ],
              ),
              Padding(
                padding: const EdgeInsets.only(bottom: 12.0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    ElevatedButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          0,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          _currentPageIndex == 0
                              ? ThemeColors.primary
                              : ThemeColors.lightPrimary,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.lightbulb_outlined,
                              color: _currentPageIndex == 0
                                  ? ThemeColors.lightPrimary
                                  : ThemeColors.black),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'discover'.tr(),
                            style: GoogleFonts.inter(
                                color: _currentPageIndex == 0
                                    ? ThemeColors.lightPrimary
                                    : ThemeColors.black),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          1,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          _currentPageIndex == 1
                              ? ThemeColors.primary
                              : ThemeColors.lightPrimary,
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Icon(Icons.bookmark_outline,
                              color: _currentPageIndex == 1
                                  ? ThemeColors.lightPrimary
                                  : ThemeColors.black),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'saved'.tr(),
                            style: GoogleFonts.inter(
                                color: _currentPageIndex == 1
                                    ? ThemeColors.lightPrimary
                                    : ThemeColors.black),
                          ),
                        ],
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        _pageController.animateToPage(
                          2,
                          duration: const Duration(milliseconds: 500),
                          curve: Curves.ease,
                        );
                      },
                      style: ButtonStyle(
                        backgroundColor: MaterialStateProperty.all(
                          _currentPageIndex == 2
                              ? ThemeColors.primary
                              : ThemeColors.lightPrimary,
                        ),
                      ),
                      child: Row(
                        children: [
                          Icon(Icons.map_outlined,
                              color: _currentPageIndex == 2
                                  ? ThemeColors.lightPrimary
                                  : ThemeColors.black),
                          const SizedBox(
                            width: 4,
                          ),
                          Text(
                            'forYou'.tr(),
                            style: GoogleFonts.inter(
                                color: _currentPageIndex == 2
                                    ? ThemeColors.lightPrimary
                                    : ThemeColors.black),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(
                child: PageView.builder(
                  itemCount: pages.length,
                  itemBuilder: (context, index) {
                    return pages[index];
                  },
                  controller: _pageController,
                  onPageChanged: (int index) {
                    setState(() {
                      _currentPageIndex = index;
                    });
                  },
                ),
              ),
            ],
          ),
        ),
        floatingActionButton: const ChatFloatingButtonWidget(),
      ),
    );
  }
}
