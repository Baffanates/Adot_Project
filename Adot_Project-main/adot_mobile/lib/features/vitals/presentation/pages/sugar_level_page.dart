import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_graph_element/get_graph_element_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/month_picker.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/paint_graph.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/sugar_level.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/sugar_modal.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class SugarLevelPage extends StatefulWidget {
  const SugarLevelPage({super.key});

  @override
  State<SugarLevelPage> createState() => _SugarLevelPageState();
}

class _SugarLevelPageState extends State<SugarLevelPage> {
  int month = DateTime.now().month;
  int year = DateTime.now().year;
  @override
  void initState() {
    context
        .read<GetGraphElementBloc>()
        .add(GetSugarGraphElementEvent(month: month, year: year));
    super.initState();
  }

  Shimmer _graphLoadingShimmer() {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Container(
        height: 200,
        width: double.infinity,
        margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<SugarBlocBloc, SugarBlocState>(
      listener: (context, state) {
        if (state is EditSugarLevelSuccessState ||
            state is AddSugarLevelSuccessState) {
          Navigator.canPop(context) ? Navigator.pop(context) : Null;

          context
              .read<GetAllSugarLevelListBloc>()
              .add(GetAllSugarLevelListEventOther());
          context
              .read<GetGraphElementBloc>()
              .add(GetSugarGraphElementEvent(month: month, year: year));
        }
        if (state is DeleteSugarLevelSuccessState) {
          context
              .read<GetGraphElementBloc>()
              .add(GetSugarGraphElementEvent(month: month, year: year));
        }
      },
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () {
              context.pop();
            },
            icon: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: const Icon(Icons.arrow_back),
            ),
          ),
          title: Text('sugarLevel'.tr(), style: GoogleFonts.inter()),
          centerTitle: true,
          actions: [
            IconButton(
                onPressed: () {
                  showModalBottomSheet(
                      // isDismissible: false,
                      isScrollControlled: true,
                      showDragHandle: true,
                      enableDrag: true,
                      context: context,
                      builder: (context) {
                        return SugarModal();
                      });
                },
                icon: const Icon(Icons.add))
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                // color: Colors.grey,

                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    MonthPickerForGraph('sugar'),
                    Center(
                      child: BlocBuilder<GetGraphElementBloc,
                          GetGraphElementState>(
                        builder: (context, state) {
                          if (state is GetGraphElementSuccessState) {
                            return PaintGraphWidget(
                              points: state.graphList,
                              title: 'sugarLevel'.tr(),
                              maxp: 126,
                              minp: 60,
                            );
                          }
                          return _graphLoadingShimmer();
                        },
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(vertical: 15, horizontal: 10),
                child: Text(
                  'allRecordedData'.tr(),
                  style: GoogleFonts.inter(
                      fontSize: 20, fontWeight: FontWeight.w500),
                ),
              ),
              const SugarLevel()
            ],
          ),
        ),
      ),
    );
  }
}
