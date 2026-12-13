import 'package:adot_mobile/features/vitals/presentation/bloc/BloodPressureBloc/blood_pressure_bloc_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_bp_graph/get_bp_graph_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/blood_pressure.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/blood_pressure_modal.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/month_picker.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/paint_graph_bp.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shimmer/shimmer.dart';

class BloodPressurePage extends StatefulWidget {
  const BloodPressurePage({super.key});

  @override
  State<BloodPressurePage> createState() => _BloodPressurePageState();
}

class _BloodPressurePageState extends State<BloodPressurePage> {
  int month = DateTime.now().month;
  int year = DateTime.now().year;

  @override
  void initState() {
    context
        .read<GetBpGraphBloc>()
        .add(GetBpGraphEventImp(month: month, year: year));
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
    return BlocListener<BloodPressureBlocBloc, BloodPressureBlocState>(
      listener: (context, state) {
        if (state is EditBloodPressureSuccessState ||
            state is AddBloodPressureSuccessState) {
          Navigator.pop(context);
          context.read<GetAllBpListBloc>().add(GetAllBpListEventOther());
          context
              .read<GetBpGraphBloc>()
              .add(GetBpGraphEventImp(month: month, year: year));
        }
        if (state is DeleteBloodPressureSuccessState) {
          context
              .read<GetBpGraphBloc>()
              .add(GetBpGraphEventImp(month: month, year: year));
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
          title: Text('bloodPressure'.tr()),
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
                      return BloodPressureModal();
                    });
              },
              icon: const Icon(Icons.add),
            ),
          ],
        ),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MonthPickerForGraph('blood'),
              SizedBox(
                width: double.infinity,
                child: BlocBuilder<GetBpGraphBloc, GetBpGraphState>(
                  builder: (context, state) {
                    if (state is GetBpGraphSuccessState) {
                      return Center(
                          child: PaintGraphBpWidget(points: state.points));
                    }
                    return _graphLoadingShimmer();
                  },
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
              const BloodPressure()
            ],
          ),
        ),
      ),
    );
  }
}
