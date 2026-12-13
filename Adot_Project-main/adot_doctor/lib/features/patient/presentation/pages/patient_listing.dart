import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/custom_text_style.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/core/shimmers/patient_listing_shimmer.dart';
import 'package:adot_doctor/core/widgets/custom_snackbar.dart';
import 'package:adot_doctor/core/widgets/loading_error.dart';
import 'package:adot_doctor/features/authentication/presentation/widgets/submit_button.dart';
import 'package:adot_doctor/features/patient/domain/usecases/get_patients_usecase.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/get_patients/get_patients_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/blocs/search_patient/search_patient_bloc.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class PatientListing extends StatefulWidget {
  @override
  State<PatientListing> createState() => _PatientListingState();
}

class _PatientListingState extends State<PatientListing> {
  TextEditingController phoneController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  void onsearch() {
    if (phoneController.text.length != 10) {
      customSnackBar('Please enter a valid phone number');
      return;
    }
    context
        .read<SearchPatientBloc>()
        .add(GetSearchedPatientEvent(phoneNumber: phoneController.text));
    Navigator.of(context).pop();
    context.push(RouteNames.existingPatient, extra: phoneController.text);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<GetPatientsBloc>().add(LoadMorePatients());
    }
  }

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.position.pixels;
    return currentScroll >= (maxScroll * 0.95);
  }

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: () async {
        context.read<GetPatientsBloc>().add(GetPatientsBlocEvent(
            GetPatientsParam(query: '', limit: 10, pageNumber: 1)));
      },
      child: Scaffold(
        floatingActionButton: FloatingActionButton(
          backgroundColor: ThemeColors.primary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
          onPressed: () {
            showModalBottomSheet(
                context: context,
                builder: (context) {
                  return Padding(
                    padding: EdgeInsets.only(
                        left: 16,
                        right: 16,
                        top: 16,
                        bottom: MediaQuery.of(context).viewInsets.bottom + 20),
                    child: SingleChildScrollView(
                      child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            Text('Add New Patient',
                                style: CustomTextStyle.titleBlack),
                            const SizedBox(
                              height: 30,
                            ),
                            Text(
                              'Connect with existing patients',
                              style: CustomTextStyle.titleBlack3,
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                            TextField(
                                controller: phoneController,
                                keyboardType: TextInputType.number,
                                textInputAction: TextInputAction.search,
                                style: CustomTextStyle.titleBlack2,
                                onSubmitted: (value) => onsearch(),
                                decoration: InputDecoration(
                                  suffixIcon: IconButton(
                                    icon: const Icon(Icons.search),
                                    onPressed: onsearch,
                                  ),
                                  hintText: 'Enter Phone Number',
                                  hintStyle: CustomTextStyle.titleBlack3,
                                  border: borderStyle(),
                                  enabledBorder: borderStyle(),
                                  focusedBorder: borderStyle(),
                                )),
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              children: [
                                Expanded(
                                  child: Container(
                                      height: 1, color: ThemeColors.grey),
                                ),
                                Text(
                                  '  Or  ',
                                  style: CustomTextStyle.titleBlack2,
                                ),
                                Expanded(
                                    child: Container(
                                        height: 1, color: ThemeColors.grey))
                              ],
                            ),
                            const SizedBox(
                              height: 20,
                            ),
                            SubmitButton(
                              onpressed: () {
                                Navigator.of(context).pop();
                                context.push(RouteNames.addNewPatient);
                              },
                              child: Text(
                                'Add New',
                                style: CustomTextStyle.nextStyle,
                              ),
                            )
                          ]),
                    ),
                  );
                });
          },
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // DoctorInfo(),
            const SizedBox(height: 20),
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Your Patients',
                      style: TextStyle(
                          color: ThemeColors.coolGray700,
                          fontSize: 16,
                          fontWeight: FontWeight.w500),
                      textAlign: TextAlign.left,
                    ),
                  ),
                ),
                SizedBox(width: MediaQuery.of(context).size.width * 0.5),
                BlocBuilder<GetPatientsBloc, GetPatientsState>(
                  builder: (context, state) {
                    if (state is GetPatientsLoaded) {
                      return Text(state.patientsListEntity.count.toString());
                    }
                    return Container();
                  },
                )
              ],
            ),
            const SizedBox(height: 10),
            Expanded(
              child: BlocBuilder<GetPatientsBloc, GetPatientsState>(
                builder: (context, state) {
                  if (state is GetPatientsLoading) {
                    return PatientListingShimmer(
                      count: 8,
                    );
                  }
                  if (state is GetPatientsFailed) {
                    return SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(),
                      child: LoadingError(
                          txt: state.errorMessage, height: 300, width: 200),
                    );
                  }
                  if (state is GetPatientsLoaded) {
                    return Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      child: ListView.builder(
                        controller: _scrollController,
                        shrinkWrap: true,
                        itemCount: state.patientsListEntity.patients.length +
                            (state.patientsListEntity.patients.length >= 10
                                ? 1
                                : 0),
                        itemBuilder: (context, index) {
                          if (index ==
                                  state.patientsListEntity.patients.length &&
                              state.patientsListEntity.patients.length >= 10) {
                            return const Center(
                              child: Padding(
                                padding: EdgeInsets.all(8.0),
                                child: SizedBox(
                                  height: 30,
                                  width: 30,
                                  child: CircularProgressIndicator(),
                                ),
                              ),
                            );
                          } else if (index <
                              state.patientsListEntity.patients.length) {
                            return PatientTile(
                                state.patientsListEntity.patients[index]);
                          } else {
                            return Container();
                          }
                        },
                      ),
                    );
                  }
                  return Container();
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  OutlineInputBorder borderStyle() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(16),
      borderSide: const BorderSide(
        color: ThemeColors.primary,
      ),
    );
  }
}
