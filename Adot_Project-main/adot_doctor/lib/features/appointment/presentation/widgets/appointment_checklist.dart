import 'package:adot_doctor/core/colors/colors.dart';
import 'package:adot_doctor/features/appointment/domain/entity/checklist_item_entity.dart';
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
        Expanded(
          child: TextField(
            enabled: widget.enabled,
            controller:
                TextEditingController(text: widget.checklistItem.description),
            onChanged: (value) {
              widget.checklistItem.description = value;
            },
            style: GoogleFonts.inter(
              color: ThemeColors.coolGray400,
              fontWeight: FontWeight.w400,
              fontSize: 13,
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
              hintText: 'Checklist',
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
