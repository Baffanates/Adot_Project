import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/widgets/loading_error.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_bp_list/get_all_bp_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_sugar_level_list/get_all_sugar_level_list_bloc.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/get_all_weight_list/get_all_weight_list_bloc.dart';

import 'package:adot_mobile/features/vitals/presentation/widgets/weight_single_widget.dart';

import 'package:adot_mobile/features/vitals/presentation/widgets/blood_single_widget.dart';
import 'package:adot_mobile/features/vitals/presentation/widgets/sugar_level_single_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class VitalsPage extends StatefulWidget {
  const VitalsPage({super.key});

  @override
  State<VitalsPage> createState() => _VitalsPageState();
}

class _VitalsPageState extends State<VitalsPage> {
  @override
  void initState() {
    context.read<GetAllWeightListBloc>().add(GetAllWeightListEventImp());
    context.read<GetAllBpListBloc>().add(GetAllBpListEventImp());
    context
        .read<GetAllSugarLevelListBloc>()
        .add(GetAllSugarLevelListEventImp());
    super.initState();
  }

  Future<void> _onRefresh() async {
    context.read<GetAllWeightListBloc>().add(GetAllWeightListEventImp());
    context.read<GetAllBpListBloc>().add(GetAllBpListEventImp());
    context
        .read<GetAllSugarLevelListBloc>()
        .add(GetAllSugarLevelListEventImp());
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
      appBar: AppBar(
        leading: TextButton(
          onPressed: () => context.pop(),
          child: const Icon(
            Icons.arrow_back,
            color: Colors.black,
          ),
        ),
        centerTitle: true,
        title: Text(
          "measurements".tr(),
          style: GoogleFonts.inter(
            fontSize: 20,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: SafeArea(
          child: RefreshIndicator(
            onRefresh: _onRefresh,
            color: ThemeColors.primary,
            child: SingleChildScrollView(
              physics: AlwaysScrollableScrollPhysics(),
              child: Column(
                children: [
                  BlocBuilder<GetAllWeightListBloc, GetAllWeightListState>(
                    builder: (context, state) {
                      if (state is GetAllWeightListSuccessState ||
                          state is GetAllWeightListLoadingState) {
                        return Column(
                          children: [
                            WeightSingleWidget(),
                            BloodPressureSingleWidget(),
                            SugarLevelSingleWidget()
                          ],
                        );
                      } else {
                        return Padding(
                          padding: EdgeInsets.only(top: height * 0.3),
                          child: LoadingError(
                            height: 90,
                            width: 90,
                            txt: "couldNotLoadData".tr(),
                          ),
                        );
                      }
                    },
                  )
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
