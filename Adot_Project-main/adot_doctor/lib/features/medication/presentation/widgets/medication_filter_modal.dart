import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/medication/domain/entity/frequency.dart';
import 'package:adot_doctor/features/medication/domain/usecase/get_medication_usecase.dart';
import 'package:adot_doctor/features/medication/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/additional_info_dropdown.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicationFilterModal extends StatefulWidget {
  String patientId;
  MedicationFilterModal({Key? key, required this.patientId}) : super(key: key);

  @override
  State<MedicationFilterModal> createState() => _MedicationFilterModalState();
}

class _MedicationFilterModalState extends State<MedicationFilterModal> {
  String frequencyFilter = MedicationFrequency.frequencies[0];
  String? mealFilter;
  String? statusFilter;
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
                      frequencyFilter = MedicationFrequency.frequencies[0];
                      mealFilter = null;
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
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Taken", style: GoogleFonts.inter(fontSize: 14)),
              SizedBox(
                height: 10,
              ),
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        if (mealFilter == MealChoice.beforeMeal) {
                          mealFilter = null;
                        } else {
                          mealFilter = MealChoice.beforeMeal;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: mealFilter == MealChoice.beforeMeal
                            ? ThemeColors.lightPrimary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(MealChoice.beforeMeal,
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
                        if (mealFilter == MealChoice.afterMeal) {
                          mealFilter = null;
                        } else {
                          mealFilter = MealChoice.afterMeal;
                        }
                      });
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        color: mealFilter == MealChoice.afterMeal
                            ? ThemeColors.lightPrimary
                            : Colors.transparent,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: ThemeColors.primary),
                      ),
                      padding: const EdgeInsets.all(10),
                      child: Text(MealChoice.afterMeal,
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
          SizedBox(
            height: 20,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text("Status", style: GoogleFonts.inter(fontSize: 14)),
              SizedBox(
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
          SizedBox(
            height: 20,
          ),
          AdditionalInfoDropdown(
            title: 'Frequency',
            dropdownValue: frequencyFilter,
            items: MedicationFrequency.frequencies,
            onChanged: (String? value) {
              setState(() {
                if (value != null) {
                  frequencyFilter = value;
                }
              });
            },
          ),
          SizedBox(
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
                    context.read<FetchMedicationsBloc>().add(
                        FetchMedicationsBlocEvent(MedicationGetParams(
                            '', widget.patientId,
                            mealFilter: mealFilter,
                            statusFilter: statusFilter,
                            frequencyFilter: frequencyFilter)));
                  },
                  child: Text(
                    "Filter",
                    style: GoogleFonts.inter(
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

class MealChoice {
  static String get beforeMeal => 'Before Meal';
  static String get afterMeal => 'After Meal';

  static List<String> get choices => <String>[
        beforeMeal,
        afterMeal,
      ];
}

class StatusChoice {
  static String get active => 'Active';
  static String get finished => 'Finished';

  static List<String> get choices => <String>[
        active,
        finished,
      ];
}
