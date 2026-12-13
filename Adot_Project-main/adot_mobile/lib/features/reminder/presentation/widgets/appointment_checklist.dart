import 'package:adot_mobile/features/reminder/domain/entity/checklist_item_entity.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class AppointmentChecklist extends StatefulWidget {
  ChecklistItemEntity checklistItem;
  Widget widget;
  bool enabled;

  AppointmentChecklist(
      {required this.checklistItem,
      Key? super.key,
      required this.widget,
      this.enabled = true});

  @override
  State<AppointmentChecklist> createState() => _AppointmentChecklistState();
}

class _AppointmentChecklistState extends State<AppointmentChecklist> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        widget.widget,
        const SizedBox(
          width: 10,
        ),
        Expanded(
          child: TextField(
            enabled: widget.enabled,
            controller:
                TextEditingController(text: widget.checklistItem.description),
            onChanged: (value) {
              widget.checklistItem.description = value;
            },
            style: GoogleFonts.inter(
              color: Colors.black,
            ),
            decoration: InputDecoration(
              contentPadding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 0),
              border: const OutlineInputBorder(
                borderSide: BorderSide.none,
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: const BorderSide(
                  color: Colors.grey,
                ),
              ),
              hintText: 'checklistPlaceholder'.tr(),
              hintStyle: GoogleFonts.inter(
                color: Colors.grey,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
