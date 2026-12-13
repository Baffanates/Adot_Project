import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/features/reminder/domain/entity/frequency.dart';
import 'package:adot_mobile/features/reminder/domain/entity/medication_entity.dart';
import 'package:adot_mobile/features/reminder/domain/entity/reminder.dart';
import 'package:adot_mobile/features/reminder/domain/usecase/delete_medication_usecase.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/fetch_medications_bloc/fetch_medications_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/bloc/medication_bloc/medication_bloc.dart';
import 'package:adot_mobile/features/reminder/presentation/widgets/appointment_item_view.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';

class MedicationModal extends StatefulWidget {
  MedicationEntity medicationEntity;
  MedicationModal({
    super.key,
    required this.medicationEntity,
  });

  @override
  State<MedicationModal> createState() => _MedicationModalState();
}

class _MedicationModalState extends State<MedicationModal> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return SingleChildScrollView(
        child: Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 10.0,
        horizontal: 15,
      ),
      child: BlocListener<MedicationBloc, MedicationBlocState>(
        listener: (context, state) {
          if (state is MedicationBlocSuccess) {
            context
                .read<FetchMedicationsBloc>()
                .add(FetchMedicationsBlocEvent());
            Navigator.of(context).pop();
          }
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                IconButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      context.push(RouteNames.medicationRoute,
                          extra: widget.medicationEntity);
                    },
                    icon: const Icon(Icons.edit)),
                IconButton(
                    onPressed: () {
                      context.read<MedicationBloc>().add(
                          DeleteMedicationBlocEvent(DeleteMedicationParam(
                              id: widget.medicationEntity.id!)));
                    },
                    icon: const Icon(Icons.delete)),
              ],
            ),
            Row(
              children: [
                Image.asset(
                  medicationTypesImages[widget.medicationEntity.type]!,
                  width: 50,
                  height: 50,
                ),
                const SizedBox(
                  width: 10,
                ),
                Text(
                  DateFormat.yMMMd().format(widget.medicationEntity.startDate),
                  style: GoogleFonts.inter(
                      fontSize: 20, fontWeight: FontWeight.w600),
                ),
              ],
            ),
            AppointmentItemView(
              name: "name".tr(),
              hintText: "name".tr(),
              controller:
                  TextEditingController(text: widget.medicationEntity.name),
            ),
            AppointmentItemView(
              name: "dose".tr(),
              hintText: "dose".tr(),
              controller:
                  TextEditingController(text: widget.medicationEntity.dosage),
            ),
            AppointmentItemView(
              name: "to_be_taken".tr(),
              hintText: "to_be_taken".tr(),
              controller:
                  TextEditingController(text: widget.medicationEntity.mealTime),
            ),
            AppointmentItemView(
              name: "frequency".tr(),
              hintText: "frequency".tr(),
              controller: TextEditingController(
                text: context.locale.languageCode == "am"
                    ? MedicationFrequency.getAmharicMapping(
                        widget.medicationEntity.frequency)
                    : widget.medicationEntity.frequency,
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "medication_time".tr(),
                    hintText: "medication_time".tr(),
                    controller: TextEditingController(
                        text: DateFormat('hh:mm a')
                            .format(widget.medicationEntity.time.toLocal())),
                  ),
                ),
                SizedBox(
                  width: width * 0.4,
                  child: AppointmentItemView(
                    name: "reminder".tr(),
                    hintText: "reminder".tr(),
                    controller: TextEditingController(
                      text: context.locale.languageCode == "am"
                          ? MedicationReminder.getAmharicMapping(
                              widget.medicationEntity.reminder)
                          : widget.medicationEntity.reminder,
                    ),
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    ));
  }
}
