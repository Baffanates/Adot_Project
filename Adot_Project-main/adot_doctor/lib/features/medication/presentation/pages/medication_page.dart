import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/shimmers/medications_shimmer.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/pages/add_medication_page.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/medication_filter_modal.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/medication_item.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';

class MedicationPage extends StatefulWidget {
  String patientId;
  MedicationPage({super.key, required this.patientId});

  @override
  State<MedicationPage> createState() => _MedicationPageState();
}

class _MedicationPageState extends State<MedicationPage> {
  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent(
          MedicationGetParams(_searchController.text, widget.patientId)));
    });
    context.read<FetchMedicationsBloc>().add(
        FetchMedicationsBlocEvent(MedicationGetParams("", widget.patientId)));
  }

  @override
  void dispose() {
    super.dispose();
    _searchController.dispose();
  }

  final TextEditingController _searchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<FetchMedicationsBloc>().add(FetchMedicationsBlocEvent(
            MedicationGetParams(_searchController.text, widget.patientId)));
      },
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: ThemeColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(50),
          ),
          onPressed: () {
            showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                builder: (context) {
                  return AddMedicationPage(patientId: widget.patientId);
                });
          },
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
        body: Container(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    width: 300,
                    child: TextField(
                      controller: _searchController,
                      cursorColor: ThemeColors.primary,
                      style: const TextStyle(
                        fontSize: 14,
                      ),
                      decoration: InputDecoration(
                        hintText: 'Search',
                        hintStyle: const TextStyle(
                          color: ThemeColors.coolGray400,
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        suffixIcon:
                            Icon(Icons.search, color: ThemeColors.coolGray500),
                        filled: true,
                        fillColor: ThemeColors.prime4,
                        enabledBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: ThemeColors.prime4),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide: BorderSide(color: ThemeColors.prime4),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: ThemeColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      icon: Icon(Icons.filter_list),
                      color: Colors.white,
                      onPressed: () {
                        showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) {
                              return MedicationFilterModal(
                                patientId: widget.patientId,
                              );
                            });
                      },
                    ),
                  ),
                ],
              ),
              BlocBuilder<FetchMedicationsBloc, FetchMedicationsState>(
                builder: (context, state) {
                  if (state is FetchMedicationsSuccess) {
                    return Expanded(
                      child: ListView.builder(
                        shrinkWrap: true,
                        itemCount: state.events.length,
                        itemBuilder: (context, index) {
                          return GestureDetector(
                            onTap: () {
                              showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  builder: (builder) {
                                    return AddMedicationPage(
                                        patientId: widget.patientId,
                                        medicationEntity: state.events[index]);
                                  });
                            },
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                                color: ThemeColors.lightGrey,
                              ),
                              padding: const EdgeInsets.all(10),
                              margin: const EdgeInsets.only(bottom: 10),
                              child: ListTile(
                                tileColor: const Color(0XFFF9FAFB),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                title: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    SizedBox(
                                      width: 200,
                                      child: Text(
                                        state.events[index].name,
                                        maxLines: 2,
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w400,
                                            color: const Color(0xFF374151),
                                            fontSize: 15),
                                      ),
                                    ),
                                    Container(
                                      margin: const EdgeInsets.only(left: 10),
                                      padding: const EdgeInsets.all(8),
                                      decoration: BoxDecoration(
                                          color: state.events[index].isActive
                                              ? const Color(0XFFDCFCE7)
                                              : const Color(0XFFDCFCE7),
                                          borderRadius:
                                              BorderRadius.circular(20)),
                                      child: Text(
                                        state.events[index].isActive
                                            ? "Active"
                                            : "Finished",
                                        style: GoogleFonts.inter(
                                            fontWeight: FontWeight.w600,
                                            color: state.events[index].isActive
                                                ? const Color(0xFF15803D)
                                                : const Color(0xFF10B981),
                                            fontSize: 11),
                                      ),
                                    ),
                                  ],
                                ),
                                subtitle: Container(
                                  margin: const EdgeInsets.only(top: 10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Wrap(
                                        spacing: 40,
                                        runSpacing: 10,
                                        children: [
                                          MedicationItem(
                                            title: 'Dosage',
                                            value: state.events[index].dosage,
                                          ),
                                          MedicationItem(
                                            title: 'Frequency',
                                            value:
                                                state.events[index].frequency,
                                          ),
                                          MedicationItem(
                                            title: 'Taken',
                                            value: state.events[index].mealTime,
                                          ),
                                          MedicationItem(
                                            title: 'Type',
                                            value: state.events[index].type,
                                          ),
                                          MedicationItem(
                                            title: 'Time',
                                            value: DateFormat("hh:mm a").format(
                                                state.events[index].time
                                                    .toLocal()),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      Wrap(
                                        spacing: 40,
                                        children: [
                                          MedicationItem(
                                            title: 'Start Date',
                                            value: DateFormat.yMMMd().format(
                                                state.events[index].startDate),
                                          ),
                                          MedicationItem(
                                            title: 'End Date',
                                            value: DateFormat.yMMMd().format(
                                                state.events[index].endDate),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state is FetchMedicationsLoading) {
                    return Expanded(child: MedicationsShimmer());
                  } else if (state is FetchMedicationsFailure) {
                    return SingleChildScrollView(
                      physics: AlwaysScrollableScrollPhysics(),
                      child: LoadingError(
                          txt: state.error, height: 300, width: 200),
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
      ),
    );
  }
}
