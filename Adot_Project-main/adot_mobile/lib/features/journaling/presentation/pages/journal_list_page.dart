import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/constants/colors.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/get_all_journal/get_all_journal_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/journal_searchfield_widget.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/shimmer_for_listing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grouped_list/grouped_list.dart';

class JournalListPage extends StatefulWidget {
  const JournalListPage({super.key});

  @override
  State<JournalListPage> createState() => _JournalListPageState();
}

class _JournalListPageState extends State<JournalListPage> {
  @override
  void initState() {
    context.read<GetAllJournalBloc>().add(GetAllJournalEventImp());
    super.initState();
  }

  Future<void> _onRefresh() async {
    context.read<GetAllJournalBloc>().add(GetAllJournalEventImp());
  }

  TextEditingController controller = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF5F5F5),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            context.pop();
          },
        ),
        centerTitle: true,
        title: Text(
          "journal".tr(),
          // style: appbarTitle,
        ),
        // actions: [IconButton(onPressed: () {}, icon: const Icon(Icons.more_vert))],
      ),
      body: RefreshIndicator(
        onRefresh: _onRefresh,
        color: ThemeColors.primary,
        child: SingleChildScrollView(
          physics: AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              SearchFieldJournal(
                  onChanged: (value) {
                    value.isEmpty
                        ? context
                            .read<GetAllJournalBloc>()
                            .add(GetAllJournalEventImp())
                        : context
                            .read<GetAllJournalBloc>()
                            .add(GetSearchedEventImp(query: value));
                  },
                  textController: controller),
              BlocBuilder<GetAllJournalBloc, GetAllJournalState>(
                builder: (context, state) {
                  if (state is GetAllJournalSuccessState) {
                    List<JournalEntity> journals =
                        state.journals.reversed.toList();

                    return GroupedListView(
                      shrinkWrap: true,
                      elements: journals,
                      groupBy: (element) => element.updatedAt != null
                          ? element.updatedAt!.year.toString()
                          : element.createdAt!.year.toString(),
                      indexedItemBuilder: (context, element, index) {
                        return GestureDetector(
                          onTap: () {
                            context.push(RouteNames.singleJouralRoute,
                                extra: element);
                          },
                          child: Container(
                            margin: EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            padding:
                                EdgeInsets.only(left: 25, top: 15, bottom: 15),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text(
                                      DateFormat.MMM()
                                          .format(element.updatedAt!),
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey,
                                          fontSize: 14),
                                    ),
                                    Text(
                                      DateFormat.d().format(element.updatedAt!),
                                      style: GoogleFonts.inter(
                                          fontWeight: FontWeight.w600,
                                          color: Colors.grey,
                                          fontSize: 18),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Container(
                                  width: 1,
                                  height: 50,
                                  color: Colors.grey,
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        DateFormat.jm().format(DateTime.parse(
                                            element.updatedAt!
                                                .toLocal()
                                                .toIso8601String())),
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            color: Colors.grey,
                                            fontSize: 12),
                                      ),
                                      Text(
                                        maxLines: 2,
                                        element.title,
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w500,
                                            fontSize: 16),
                                      ),
                                    ],
                                  ),
                                ),
                                const Icon(Icons.arrow_forward_ios,
                                    size: 18, color: Colors.grey),
                                const SizedBox(
                                  width: 20,
                                )
                              ],
                            ),
                          ),
                        );
                      },
                      order: GroupedListOrder.DESC,
                      itemComparator: ((element1, element2) =>
                          element1.updatedAt!.compareTo(element2.updatedAt!)),
                      groupComparator: (value1, value2) => value1.compareTo(
                        value2,
                      ),
                      groupSeparatorBuilder: (String groupByValue) => Container(
                        padding: EdgeInsets.only(left: 25, top: 10, bottom: 10),
                        child: Text(
                          groupByValue,
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w600, fontSize: 16),
                        ),
                      ),
                    );

                    // return journals.isNotEmpty
                    //     ? ListView.builder(
                    //         shrinkWrap: true,
                    //         physics: NeverScrollableScrollPhysics(),
                    //         itemCount: state.journals.length,
                    //         itemBuilder: (context, index) {
                    //           return Padding(
                    //             padding: const EdgeInsets.only(
                    //                 top: 8, left: 16, right: 16, bottom: 8),
                    //             child: ListTile(
                    //               onTap: () {
                    //                 context.push(RouteNames.singleJouralRoute,
                    //                     extra: journals[index]);
                    //               },
                    //               minVerticalPadding: 20,
                    //               shape: RoundedRectangleBorder(
                    //                   borderRadius: BorderRadius.circular(15)),
                    //               tileColor: Colors.white,
                    //               leading: Image.asset(
                    //                 AppImages.journalIcon,
                    //                 height: 30,
                    //                 width: 30,
                    //               ),
                    //               subtitle: Text(
                    //                 DateFormat.yMMMd()
                    //                     .format(journals[index].createdAt!),
                    //                 style:
                    //                     GoogleFonts.inter(color: Colors.grey),
                    //               ),
                    //               title: Text(
                    //                 journals[index].title,
                    //                 style: bodyTitle,
                    //               ),
                    //               trailing: const Icon(
                    //                 Icons.arrow_forward_ios,
                    //                 size: 25,
                    //                 color: Colors.grey,
                    //               ),
                    //             ),
                    //           );
                    //         })
                    //     : EmptyListWatermark(text: "noJournalFound".tr());
                  } else if (state is GetAllJournalLoadingState) {
                    return ShimmerForListing();
                  } else {
                    return LoadingError(
                        txt: "couldNotLoadData".tr(), height: 120, width: 120);
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
