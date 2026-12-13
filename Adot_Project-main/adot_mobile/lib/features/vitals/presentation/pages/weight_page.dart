import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_graph_element/get_graph_element_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/month_picker.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/paint_graph.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/weight.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/weight_modal.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class WeightPage extends StatefulWidget {
  const WeightPage({super.key});

  @override
  State<WeightPage> createState() => _WeightPageState();
}

class _WeightPageState extends State<WeightPage> {
  int year = DateTime.now().year;
  int month = DateTime.now().month;
  @override
  void initState() {
    context
        .read<GetGraphElementBloc>()
        .add(GetWeightGraphElementEvent(month: month, year: year));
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
    return BlocListener<VitalsBloc, VitalsState>(
      listener: (context, state) {
        if (state is EditWeightSuccessState || state is AddWeightSuccessState) {
          print(state);
          Navigator.canPop(context) ? Navigator.pop(context) : Null;
          context
              .read<GetAllWeightListBloc>()
              .add(GetAllWeightListEventOther());
          context
              .read<GetGraphElementBloc>()
              .add(GetWeightGraphElementEvent(month: month, year: year));
        }
        if (state is DeleteWeightSuccessState) {
          context
              .read<GetGraphElementBloc>()
              .add(GetWeightGraphElementEvent(month: month, year: year));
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
          title: Text('weight'.tr()),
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
                        return WeightModal();
                      });
                },
                icon: const Icon(Icons.add))
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              SizedBox(
                width: double.infinity,
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    MonthPickerForGraph('weight'),
                    Center(
                      child: BlocBuilder<GetGraphElementBloc,
                          GetGraphElementState>(
                        builder: (context, state) {
                          if (state is GetGraphElementSuccessState) {
                            return PaintGraphWidget(
                              points: state.graphList,
                              title: 'weightKg'.tr(),
                              maxp: 40,
                              minp: 150,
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
              const Weight()
            ],
          ),
        ),
      ),
    );
  }
}
