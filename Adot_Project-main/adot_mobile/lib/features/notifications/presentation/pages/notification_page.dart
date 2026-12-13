import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:adot_mobile/core/shared_preference.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/shimmer_for_listing.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/bloc/new_notification/new_notification_bloc.dart';
import 'package:adot_mobile/features/notifications/presentation/bloc/notification_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:grouped_list/grouped_list.dart';
import 'package:intl/intl.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  int newNotification = 0;
  @override
  void initState() {
    context.read<NotificationBloc>().add(GetNotificationEvent());
    newNotification = UserSimplePrefernce.getNewNotificationNumber();
    context.read<NewNotificationBloc>().add(ResetNotificationNumber());
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "notification".tr(),
          style: GoogleFonts.inter(fontSize: 18, color: Colors.black),
        ),
        centerTitle: true,
        scrolledUnderElevation: 0,
      ),
      body: BlocBuilder<NotificationBloc, NotificationState>(
        builder: (context, state) {
          if (state is NotificationLoading) return ShimmerForListing();

          if (state is NotificationLoaded) {
            return state.notifications.isEmpty
                ? Center(
                    child: EmptyListWatermark(text: "noNewNotification".tr()),
                  )
                : GroupedListView(
                    elements: state.notifications,
                    groupBy: (element) => DateFormat.MMMd().format(
                      DateTime.parse(
                        element.date.toIso8601String(),
                      ),
                    ),
                    order: GroupedListOrder.DESC,
                    itemComparator: ((element1, element2) =>
                        element1.date.compareTo(element2.date)),
                    groupComparator: (value1, value2) =>
                        DateFormat.MMMd().parse(value1).compareTo(
                              DateFormat.MMMd().parse(value2),
                            ),
                    floatingHeader: true,
                    groupSeparatorBuilder: (String groupByValue) => Container(
                      padding: EdgeInsets.only(left: 25, top: 10, bottom: 10),
                      child: Text(
                        groupByValue,
                        style: GoogleFonts.inter(
                            fontWeight: FontWeight.w600, fontSize: 12),
                      ),
                    ),
                    indexedItemBuilder: (context, element, index) =>
                        Dismissible(
                      key: Key(element.id),
                      onDismissed: (direction) {
                        context
                            .read<NotificationBloc>()
                            .add(DeleteNotificationEvent(element.id));
                        print(index);
                        print(newNotification);
                        if (index < newNotification) {
                          newNotification--;
                        }
                        setState(() {
                          state.notifications.remove(element);
                        });
                      },
                      direction: DismissDirection.endToStart,
                      background: Container(
                        alignment: Alignment.centerRight,
                        color: ThemeColors.primary,
                        child: Icon(
                          Icons.delete,
                          color: Colors.white,
                        ),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Material(
                          color: newNotification > index
                              ? ThemeColors.lightPrimary
                              : Colors.white,
                          elevation: 0.3,
                          borderRadius: BorderRadius.circular(10),
                          child: ListTile(
                            leading: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                newNotification > index
                                    ? Icon(
                                        Icons.circle,
                                        color: ThemeColors.primary,
                                        size: 10,
                                      )
                                    : SizedBox(),
                                SizedBox(
                                  width: 5,
                                ),
                                CircleAvatar(
                                  backgroundColor: Colors.white,
                                  radius: 20,
                                  child: Image.asset(
                                    AppImages.calendar,
                                    height: 30,
                                    width: 30,
                                  ),
                                ),
                              ],
                            ),
                            title: Text(element.title,
                                style: GoogleFonts.inter(
                                    fontSize: 16, fontWeight: FontWeight.w500)),
                            subtitle:
                                Text(element.body, style: GoogleFonts.inter()),
                            trailing: Text(
                                DateFormat.jm().format(
                                  DateTime.parse(
                                    element.date.toIso8601String(),
                                  ),
                                ),
                                style: GoogleFonts.inter(
                                    fontSize: 12, fontWeight: FontWeight.w400)),
                          ),
                        ),
                      ),
                    ),
                    separator: Container(
                      color: ThemeColors.primary,
                      height: 0.1,
                      margin: EdgeInsets.symmetric(horizontal: 30),
                    ),
                  );
          } else {
            return EmptyListWatermark(text: "Something went wrong");
          }
        },
      ),
    );
  }
}
