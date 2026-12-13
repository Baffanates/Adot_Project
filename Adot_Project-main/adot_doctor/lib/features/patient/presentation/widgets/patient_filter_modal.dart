import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/additional_info_dropdown.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class PatientFilterModal extends StatefulWidget {
  PatientFilterModal({Key? key, this.searchController}) : super(key: key);
  TextEditingController? searchController;

  @override
  State<PatientFilterModal> createState() => _PatientFilterModalState();
}

class _PatientFilterModalState extends State<PatientFilterModal> {
  // String frequencyFilter = MedicationFrequency.frequencies[0];
  String? trimesterFilter;
  String? statusFilter;
  String sortFilter = SortChoice.choices[0];
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Filter", style: GoogleFonts.inter(fontSize: 20)),
              GestureDetector(
                  onTap: () {
                    setState(() {
                      // frequencyFilter = MedicationFrequency.frequencies[0];
                      trimesterFilter = null;
                      statusFilter = null;
                    });
                  },
                  child: Text("Reset all",
                      style: GoogleFonts.inter(
                          fontSize: 14,
                          color: ThemeColors.primary,
                          fontWeight: FontWeight.w400))),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Trimester", style: GoogleFonts.inter(fontSize: 14)),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (trimesterFilter == TrimesterChoice.firstTrimester) {
                          trimesterFilter = null;
                        } else {
                          trimesterFilter = TrimesterChoice.firstTrimester;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: trimesterFilter == TrimesterChoice.firstTrimester
                            ? ThemeColors.lightPrimary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(TrimesterChoice.firstTrimester,
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (trimesterFilter ==
                            TrimesterChoice.secondTrimester) {
                          trimesterFilter = null;
                        } else {
                          trimesterFilter = TrimesterChoice.secondTrimester;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            trimesterFilter == TrimesterChoice.secondTrimester
                                ? ThemeColors.lightPrimary
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(TrimesterChoice.secondTrimester,
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (trimesterFilter == TrimesterChoice.thirdTrimester) {
                          trimesterFilter = null;
                        } else {
                          trimesterFilter = TrimesterChoice.thirdTrimester;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: trimesterFilter == TrimesterChoice.thirdTrimester
                            ? ThemeColors.lightPrimary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(TrimesterChoice.thirdTrimester,
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (trimesterFilter ==
                            TrimesterChoice.fourthTrimester) {
                          trimesterFilter = null;
                        } else {
                          trimesterFilter = TrimesterChoice.fourthTrimester;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color:
                            trimesterFilter == TrimesterChoice.fourthTrimester
                                ? ThemeColors.lightPrimary
                                : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(TrimesterChoice.fourthTrimester,
                          style: GoogleFonts.inter(
                              color: ThemeColors.primary,
                              fontSize: 14,
                              fontWeight: FontWeight.w400)),
                    ),
                  ),
                ],
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Status", style: GoogleFonts.inter(fontSize: 14)),
              const SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (statusFilter == StatusChoice.active) {
                              statusFilter = null;
                            } else {
                              statusFilter = StatusChoice.active;
                            }
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: statusFilter == StatusChoice.active
                                ? ThemeColors.lightPrimary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: ThemeColors.primary),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: Text(StatusChoice.active,
                              style: GoogleFonts.inter(
                                  color: ThemeColors.primary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400)),
                        ),
                      ),
                      const SizedBox(
                        width: 20,
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            if (statusFilter == StatusChoice.finished) {
                              statusFilter = null;
                            } else {
                              statusFilter = StatusChoice.finished;
                            }
                          });
                        },
                        child: Container(
                          decoration: BoxDecoration(
                            color: statusFilter == StatusChoice.finished
                                ? ThemeColors.lightPrimary
                                : Colors.transparent,
                            borderRadius: BorderRadius.circular(30),
                            border: Border.all(color: ThemeColors.primary),
                          ),
                          padding: const EdgeInsets.all(10),
                          child: Text(StatusChoice.finished,
                              style: GoogleFonts.inter(
                                  color: ThemeColors.primary,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w400)),
                        ),
                      ),
                    ],
                  )
                ],
              )
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          AdditionalInfoDropdown(
            title: 'Sort by',
            dropdownValue: sortFilter,
            items: SortChoice.choices,
            onChanged: (String? value) {
              setState(() {
                if (value != null) {
                  sortFilter = value;
                }
              });
            },
          ),
          const SizedBox(
            height: 20,
          ),
          BlocBuilder<FetchMedicationsBloc, FetchMedicationsState>(
            builder: (context, state) {
              if (state is FetchMedicationsLoading) {
                return SubmitButton(
                    onpressed: () {},
                    child:
                        const CircularProgressIndicator(color: Colors.white));
              }
              return SubmitButton(
                  onpressed: () {
                    context
                        .read<GetPatientsBloc>()
                        .add(GetPatientsBlocEvent(GetPatientsParam(
                          query: widget.searchController == null
                              ? ""
                              : widget.searchController!.text,
                          status: statusFilter,
                          trimester: trimesterFilter?.toLowerCase(),
                          sortBy: SortChoice.sortValue(sortFilter),
                          limit: 10,
                          pageNumber: 1
                        )));
                  },
                  child: Text(
                    "Filter",
                    style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: Colors.white,
                        fontWeight: FontWeight.w400),
                  ));
            },
          )
        ],
      ),
    );
  }
}

class TrimesterChoice {
  static String get firstTrimester => 'First';
  static String get secondTrimester => 'Second';
  static String get thirdTrimester => 'Third';
  static String get fourthTrimester => 'Post';

  static List<String> get choices => <String>[
        firstTrimester,
        secondTrimester,
        thirdTrimester,
        fourthTrimester
      ];
}

class StatusChoice {
  static String get active => 'Active';
  static String get finished => 'Pending';

  static List<String> get choices => <String>[
        active,
        finished,
      ];
}

class SortChoice {
  static String get dueDate => 'Due date';

  static Map<String, String> pairs = <String, String>{
    dueDate: 'dueDate',
  };

  static String sortValue(String value) {
    return pairs[value]!;
  }

  static List<String> get choices => <String>[
        dueDate,
      ];
}
