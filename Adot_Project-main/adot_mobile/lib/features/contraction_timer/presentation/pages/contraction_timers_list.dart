import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/bloc/get_contraction_timers/get_contraction_timers_bloc.dart';
import 'package:adot_mobile/features/contraction_timer/presentation/widgets/contraction_session_widget.dart';
import 'package:adot_mobile/core/widgets/empty_list_watermark.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:shimmer/shimmer.dart';
import 'package:google_fonts/google_fonts.dart';

class ContractionTimersListPage extends StatefulWidget {
  const ContractionTimersListPage({super.key});

  @override
  State<ContractionTimersListPage> createState() =>
      _ContractionTimersListPageState();
}

class _ContractionTimersListPageState extends State<ContractionTimersListPage> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    context.read<GetContractionTimersBloc>().add(GetContractionTimersEvent());
  }

  Shimmer _contractionTimerLoadingShimmer() {
    return Shimmer.fromColors(
      direction: ShimmerDirection.ltr,
      baseColor: const Color.fromARGB(255, 236, 235, 235),
      highlightColor: const Color(0xffF9F8F8),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ...List.generate(
              4,
              (idx) => Container(
                height: 40,
                width: double.infinity,
                margin:
                    const EdgeInsets.symmetric(vertical: 10, horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        title: Text(
          "allRecordedContractionsTitle".tr(),
          style: GoogleFonts.inter(
            fontSize: 20,
          ),
        ),
        centerTitle: true,
      ),
      body: BlocBuilder<GetContractionTimersBloc, GetContractionTimersState>(
        builder: (context, state) {
          if (state is GetContractionTimersLoaded) {
            if (state.contractionSessions.isEmpty) {
              return Column(children: [
                EmptyListWatermark(text: 'noRecordedContractionsText'.tr())
              ]);
            }
            return ListView.builder(
              itemBuilder: (context, index) {
                return ContractionSessionWidget(
                  index: index + 1,
                  contractionSessionEntity: state.contractionSessions[index],
                );
              },
              itemCount: state.contractionSessions.length,
            );
          } else if (state is GetContractionTimersLoading) {
            return Center(
              child: _contractionTimerLoadingShimmer(),
            );
          } else {
            return Center(
              child: LoadingError(
                  txt: "loadingErrorText".tr(), height: 90, width: 90),
            );
          }
        },
      ),
    );
  }
}
