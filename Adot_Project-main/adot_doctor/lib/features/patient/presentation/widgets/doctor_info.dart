import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/core/constants/app_images.dart';
import 'package:adot_doctor/core/routes/route_names.dart';
import 'package:adot_doctor/features/authentication/presentation/blocs/get_doctor_profile/get_doctor_profile_bloc.dart';
import 'package:adot_doctor/features/medication/presentation/widgets/medication_filter_modal.dart';
import 'package:adot_doctor/features/patient/presentation/widgets/patient_filter_modal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class DoctorInfo extends StatelessWidget {
  DoctorInfo({
    super.key,
    required this.enableSearch,
    this.searchController,
  });
  bool enableSearch;
  TextEditingController? searchController;

  @override
  Widget build(BuildContext context) {
    return Container(
      // height: 200,

      padding: const EdgeInsets.only(top: 54, left: 16, right: 16, bottom: 16),
      decoration: const BoxDecoration(color: ThemeColors.prime10),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BlocBuilder<GetDoctorProfileBloc, GetDoctorProfileState>(
                builder: (context, state) {
                  if (state is GetDoctorProfileLoaded) {
                    return Row(
                      children: [
                        const CircleAvatar(
                          radius:
                              30, // Increase the radius to increase the size
                          backgroundImage: AssetImage(AppImages.womanAvater),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${state.doctor.firstName} ${state.doctor.lastName}',
                              style: const TextStyle(
                                color: ThemeColors.coolGray600,
                                fontWeight: FontWeight.w500,
                                fontSize: 16,
                              ),
                            ),
                            const Text(
                              'General Practitioner',
                              style: TextStyle(
                                color: ThemeColors.coolGray500,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      ],
                    );
                  } else {
                    return Container();
                  }
                },
              ),
              IconButton(
                icon: const Padding(
                  padding: EdgeInsets.only(left: 8.0),
                  child: Icon(
                    Icons.notifications_outlined,
                    size: 40,
                  ),
                ),
                onPressed: () {
                  context.push(RouteNames.notificationRoute);
                },
              )
            ],
          ),
          if (enableSearch)
            Padding(
              padding: const EdgeInsets.only(top: 15.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: TextField(
                      controller: searchController,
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
                        suffixIcon: const Icon(Icons.search,
                            color: ThemeColors.coolGray500),
                        filled: true,
                        fillColor: ThemeColors.prime4,
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: ThemeColors.prime4),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: ThemeColors.prime4),
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Container(
                    height: 40,
                    width: 40,
                    decoration: BoxDecoration(
                      color: ThemeColors.primary,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: IconButton(
                      icon: const Icon(Icons.filter_list),
                      color: Colors.white,
                      onPressed: () {
                        showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            builder: (context) {
                              return PatientFilterModal(
                                  searchController: searchController);
                            });
                      },
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }
}
