import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class KickCounter extends StatefulWidget {
  final onbackpressed;
  const KickCounter({required this.onbackpressed, super.key});

  @override
  State<KickCounter> createState() => _KickCounterState();
}

class _KickCounterState extends State<KickCounter> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  onPressed: () => widget.onbackpressed(),
                  icon: const Icon(Icons.arrow_back),
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  "Kick Counter",
                  style: GoogleFonts.inter(
                    fontWeight: FontWeight.w600,
                    fontSize: 18,
                  ),
                ),
              ],
            ),
            BlocBuilder<GetAllkicksBloc, GetAllkicksState>(
              builder: (context, state) {
                if (state is GetAllkicksSuccessState) {
                  return Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: state.kicks.length,
                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 10),
                          child: ListTile(
                            tileColor: const Color(0XFFF9FAFB),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            leading: Container(
                                padding: const EdgeInsets.all(10),
                                width: 60,
                                height: 60,
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(30),
                                    color: const Color(0XFFF9FAFB)),
                                child: Image.asset(AppImages.kick)),
                            title: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  DateFormat.yMMMd()
                                      .format(state.kicks[index].createdAt!),
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: const Color(0xFF9CA3AF)),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  state.kicks[index].count == 1
                                      ? "${state.kicks[index].count} kick"
                                      : '${state.kicks[index].count} kicks',
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 16,
                                      color: const Color(0xFF6B7280)),
                                ),
                              ],
                            ),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(
                                  state.kicks[index].flag,
                                  style: GoogleFonts.inter(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                      color: const Color(0xFF6B7280)),
                                ),
                                const SizedBox(
                                  width: 10,
                                ),
                                Icon(
                                  Icons.circle,
                                  color: state.kicks[index].flag == 'Normal'
                                      ? Color(0xFF86EFAC)
                                      : Color(0xFFFCA5A5),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  );
                } else if (state is GetAllkicksLoadingState) {
                  return const Center(
                    child: CircularProgressIndicator(),
                  );
                } else {
                  return const Center(
                    child: Text('No Data Found'),
                  );
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
