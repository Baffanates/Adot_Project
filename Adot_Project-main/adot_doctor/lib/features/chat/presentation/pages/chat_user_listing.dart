import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/shimmers/patient_listing_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/chat/data/data_source/socket_method.dart';
import 'package:adot_doctor/features/chat/presentation/blocs/chat_user/chat_user_bloc.dart';
import 'package:adot_doctor/features/chat/presentation/pages/chatting_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ChatListingPage extends StatefulWidget {
  const ChatListingPage({super.key});

  @override
  State<ChatListingPage> createState() => _ChatListingPageState();
}

class _ChatListingPageState extends State<ChatListingPage> {
  SocketMethod socketMethod = SocketMethod();
  @override
  void initState() {
    super.initState();
    socketMethod.recieveMessage(context, null);
    socketMethod.isOnline(context);
    if (context.read<ChatUserBloc>().state is! ChatUserSuccess) {
      context.read<ChatUserBloc>().add(GetChatUserEvent());
    }
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<ChatUserBloc>().add(GetChatUserEvent());
      },
      child: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // DoctorInfo(),
              SizedBox(height: 10),
              Text(
                'Chats',
                style: CustomTextStyle.titleBlack,
              ),
              SizedBox(height: 10),
              BlocBuilder<ChatUserBloc, ChatUserState>(
                builder: (context, state) {
                  if (state is ChatUserLoading) {
                    return PatientListingShimmer();
                  }
                  if (state is ChatUserError) {
                    return SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: LoadingError(
                          txt: state.error, height: 300, width: 200),
                    );
                  }
                  if (state is ChatUserSuccess) {
                    final users = state.users;
                    return Expanded(
                      child: ListView.builder(
                          itemCount: users.length,
                          itemBuilder: (context, index) {
                            return Column(
                              children: [
                                ListTile(
                                  onTap: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(
                                            builder: (context) => ChattingPage(
                                                chatUser: users[index])));
                                  },
                                  leading: CircleAvatar(
                                    backgroundImage:
                                        AssetImage(AppImages.womanAvater),
                                  ),
                                  title: Text(
                                    '${users[index].participants[0].user.firstName} ${users[index].participants[0].user.lastName}',
                                    style: CustomTextStyle.titleBlack2,
                                  ),
                                  subtitle: Text(
                                    '${users[index].latestMessage.content}',
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: CustomTextStyle.bodyGraySmall,
                                  ),
                                  trailing: Column(
                                    children: [
                                      Text(
                                          '${DateFormat.jm().format(users[index].latestMessage.updatedAt)}'),
                                      users[index].participants[1].unreadCount >
                                              0
                                          ? Container(
                                              padding: EdgeInsets.all(8),
                                              decoration: BoxDecoration(
                                                  color: Colors.green,
                                                  shape: BoxShape.circle),
                                              child: Text(
                                                  users[index]
                                                      .participants[1]
                                                      .unreadCount
                                                      .toString(),
                                                  style: CustomTextStyle
                                                      .whiteTextSmall),
                                            )
                                          : SizedBox()
                                    ],
                                  ),
                                ),
                                Divider()
                              ],
                            );
                          }),
                    );
                  }
                  return Container();
                },
              )
            ],
          ),
        ),
      ),
    );
  }
}
