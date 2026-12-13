import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/features/appointment/domain/usecase/get_appointment_usecase.dart';
import 'package:adot_doctor/features/appointment/presentation/bloc/fetch_appointments_bloc/fetch_appointments_bloc.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/appointment_calendar.dart';
import 'package:adot_doctor/features/appointment/presentation/pages/appointment_listing.dart';
import 'package:adot_doctor/features/contraction_timer/presentation/pages/contraction_timer.dart';
import 'package:adot_doctor/features/kick_counter/domain/usecase/get_kick_list_usecase.dart';
import 'package:adot_doctor/features/kick_counter/presentation/bloc/getAllKicks/get_allkicks_bloc.dart';
import 'package:adot_doctor/features/kick_counter/presentation/pages/kick_counter.dart';
import 'package:adot_doctor/features/medication/presentation/pages/medication_page.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/patient_info/patient_info_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/pages/general_patient_information.dart';
import 'package:adot_doctor/features/patient/presentation/pages/measurement_tools.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_info_app_bar.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_graph/blood_pressure_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/blood_pressure_listing/blood_pressure_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_graph/sugar_level_graph_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/sugar_level_listing/sugar_level_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_graph_listing/weight_graph_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/blocs/weight_listing/weight_listing_bloc.dart';
import 'package:adot_doctor/features/vitals/presentation/pages/vitals_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PatientInformationTab extends StatefulWidget {
  GeneralPatientInformationExtra extra;

  PatientInformationTab({super.key, required this.extra});

  @override
  State<PatientInformationTab> createState() => _PatientInformationTabState();
}

class _PatientInformationTabState extends State<PatientInformationTab> {
  int _measurementIndex = 0;

  void initState() {
    super.initState();
    initializeAll();
  }

  void dispose() {
    super.dispose();
  }

  void initializeAll() {
    context
        .read<PatientInfoBloc>()
        .add(GetPatientInfoEvent(patientId: widget.extra.patientId));
    context
        .read<WeightListingBloc>()
        .add(GetWeightListingEvent(patientId: widget.extra.patientId));
    context.read<WeightGraphListingBloc>().add(GetWeightGraphListingEvent(
        patientId: widget.extra.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
    context
        .read<SugarLevelListingBloc>()
        .add(GetSugarLevelListingEvent(patientId: widget.extra.patientId));

    context.read<SugarLevelGraphBloc>().add(GetSugarLevelGraphEvent(
        patientId: widget.extra.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
    context
        .read<BloodPressureListingBloc>()
        .add(GetBloodPressureListingEvent(patientId: widget.extra.patientId));
    context.read<BloodPressureGraphBloc>().add(GetBloodPressureGraphEvent(
        patientId: widget.extra.patientId,
        year: DateTime.now().year,
        month: DateTime.now().month));
    context
        .read<GetAllkicksBloc>()
        .add(GetAllKicksListEvent(GetKickListParam(widget.extra.patientId)));
    context.read<FetchAppointmentsBloc>().add(FetchAppointmentsBlocEvent(
        GetAppointmentParams(patientId: widget.extra.patientId, pageNumber: 1, limit: 10)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.all(
          16.0,
        ),
        child: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              SizedBox(height: 16.0),
              PatientInfoAppbar(),
              SizedBox(height: 16.0),
              TabBar(
                  tabAlignment: TabAlignment.start,
                  isScrollable: true,
                  unselectedLabelStyle: CustomTextStyle.titleBlack3,
                  labelStyle: CustomTextStyle.bodyPrimary,
                  labelColor: ThemeColors.primary,
                  indicatorColor: ThemeColors.primary,
                  indicatorWeight: 2.0,
                  indicatorSize: TabBarIndicatorSize.label,
                  tabs: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('General'),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('Measurements'),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('Appointments'),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: Text('Medications'),
                    ),
                  ]),
              SizedBox(
                height: 16,
              ),
              Expanded(
                child: TabBarView(children: [
                  GeneralPatientInformation(patientId: widget.extra.patientId),
                  _measurementIndex == 0
                      ? MeasurementToolsPage(
                          patientId: widget.extra.patientId,
                          vitalshowMorePressed: () {
                            setState(() {
                              _measurementIndex = 1;
                            });
                          },
                          kickshowMorePressed: () {
                            setState(() {
                              _measurementIndex = 2;
                            });
                          },
                          contractionshowMorePressed: () {
                            setState(() {
                              _measurementIndex = 3;
                            });
                          },
                        )
                      : _measurementIndex == 1
                          ? VitalsPage(
                              patientId: widget.extra.patientId,
                              onBackPress: () {
                                setState(() {
                                  _measurementIndex = 0;
                                });
                              })
                          : _measurementIndex == 2
                              ? KickCounter(onbackpressed: () {
                                  setState(() {
                                    _measurementIndex = 0;
                                  });
                                })
                              : _measurementIndex == 3
                                  ? ContractionTimer(
                                      onbackPressed: () {
                                        setState(() {
                                          _measurementIndex = 0;
                                        });
                                      },
                                    )
                                  : Container(),
                  AppointmentListing(
                    patientId: widget.extra.patientId,
                  ),
                  MedicationPage(
                    patientId: widget.extra.patientId,
                  ),
                ]),
              )
            ],
          ),
        ),
      ),
    );
  }
}

class GeneralPatientInformationExtra {
  String patientId;
  GeneralPatientInformationExtra({required this.patientId});
}
