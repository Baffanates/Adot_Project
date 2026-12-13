import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:adot_mobile/features/kick_counter/domain/entity/kick_entity.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_mobile/features/kick_counter/presentation/bloc/kick_counter/kick_counter_bloc.dart';
import 'package:adot_mobile/features/kick_counter/presentation/widget/kick_back.dart';
import 'package:adot_mobile/features/kick_counter/presentation/widget/kick_button.dart';
import 'package:adot_mobile/features/kick_counter/presentation/widget/kick_list_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class KickCounterPage extends StatefulWidget {
  const KickCounterPage({super.key});

  @override
  State<KickCounterPage> createState() => _KickCounterPageState();
}

class _KickCounterPageState extends State<KickCounterPage> {
  @override
  void initState() {
    super.initState();

    context.read<GetAllkicksBloc>().add(GetAllKicksListEvent());
  }

  int counter = 0;
  void increment() {
    setState(() {
      counter++;
    });
  }

  void decrement() {
    setState(() {
      if (counter > 0) {
        counter--;
      }
    });
  }

  Shimmer _KickCounterLoadingShimmer() {
    var width = MediaQuery.of(context).size.width;
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ...List.generate(
            3,
            (idx) => Container(
              height: 30,
              width: double.infinity,
              margin: const EdgeInsets.symmetric(vertical: 10, horizontal: 8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return BlocListener<KickCounterBloc, KickCounterState>(
      listener: (context, state) {
        if (state is KickCounterSuccessState) {
          counter = 0;
          context.read<GetAllkicksBloc>().add(GetAllKicksListEvent());
        }
        if (state is KickCounterErrorState) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text("unableToAddKick".tr())));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: const Icon(Icons.arrow_back),
          ),
          title: Text(
            "kickCounterTitle".tr(),
            style: GoogleFonts.inter(fontSize: 20),
          ),
          centerTitle: true,
        ),
        backgroundColor: ThemeColors.backgroundColor,
        body: SingleChildScrollView(
          physics: const NeverScrollableScrollPhysics(),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: SafeArea(
              child: SingleChildScrollView(
                  child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      '$counter',
                      style: GoogleFonts.inter(
                          fontSize: 80,
                          fontWeight: FontWeight.bold,
                          color: ThemeColors.primary),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      SizedBox(
                        width: width * 0.1,
                      ),
                      KickButton(
                        increment: increment,
                      ),
                      KickBackWidget(
                        decrement: decrement,
                      )
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "babyKicks".tr(),
                    style: GoogleFonts.inter(
                        fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  BlocBuilder<GetAllkicksBloc, GetAllkicksState>(
                    builder: (context, state) {
                      if (state is GetAllkicksSuccessState) {
                        List<KickEntity> kicks = state.kicks;
                        return SizedBox(
                          height: height * 0.3,
                          child:
                              KickListWidget(entity: kicks.reversed.toList()),
                        );
                      } else if (state is GetAllkicksErrorState) {
                        return LoadingError(
                            txt: "loadingErrorText".tr(),
                            width: 90,
                            height: 90);
                      } else {
                        return Center(
                          child: _KickCounterLoadingShimmer(),
                        );
                      }
                    },
                  ),
                  const SizedBox(
                    height: 60,
                  ),
                ],
              )),
            ),
          ),
        ),
        bottomNavigationBar: Padding(
          padding:
              const EdgeInsets.only(left: 8.0, right: 8, top: 20.0, bottom: 40),
          child: SizedBox(
            width: double.infinity,
            child: TextButton(
              style: ButtonStyle(
                backgroundColor: counter == 0
                    ? WidgetStateProperty.all<Color>(Colors.grey)
                    : WidgetStateProperty.all<Color>(ThemeColors.primary),
                minimumSize: WidgetStateProperty.all<Size>(
                  const Size(
                      double.infinity, 50.0), // Width and height of the button
                ),
                shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                        10.0), // Adjust the radius as needed
                  ),
                ),
              ),
              onPressed: () async {
                if (counter == 0) {
                  return;
                }
                context
                    .read<KickCounterBloc>()
                    .add(KickCounterAddedEvent(kickCount: counter));
              },
              child: BlocBuilder<KickCounterBloc, KickCounterState>(
                builder: (context, state) {
                  if (state is KickCounterLoadingstate) {
                    return Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Text("savingText".tr(),
                            style: GoogleFonts.inter(
                                color: Colors.white,
                                fontWeight: FontWeight.w500))
                      ],
                    );
                  }
                  return Text('saveDataText'.tr(),
                      style: GoogleFonts.inter(
                          color: Colors.white, fontWeight: FontWeight.w500));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
