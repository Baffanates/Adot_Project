import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/vitals/domain/entities/blood_pressure_entity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/BloodPressureBloc/blood_pressure_bloc_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class BloodPressureModal extends StatefulWidget {
  final BloodPressureEntity? bloodPressureEntity;
  BloodPressureModal({this.bloodPressureEntity, super.key});

  @override
  State<BloodPressureModal> createState() => _BloodPressureModalState();
}

class _BloodPressureModalState extends State<BloodPressureModal> {
  void showScaffoldErrorMessage() {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
        margin: EdgeInsets.only(
            bottom: MediaQuery.of(context).size.height - 100,
            left: 10,
            right: 10),
        behavior: SnackBarBehavior.floating,
        backgroundColor: ThemeColors.primary,
        dismissDirection: DismissDirection.up,
        duration: const Duration(seconds: 2),
        content: Text('invalid_input'.tr())));
  }

  void _onAddButton() {
    FocusScope.of(context).unfocus();
    try {
      if (double.parse(_systolic.text.trim()) > 270 ||
          double.parse(_diastolic.text.trim()) < 50 ||
          double.parse(_systolic.text.trim()) < 50 ||
          double.parse(_diastolic.text.trim()) > 270) {
        throw Exception();
      }
      context.read<BloodPressureBlocBloc>().add(AddBloodPressureEvent(
            unit: dropDownValue,
            createdAt: createdDate,
            systolic: int.parse(_systolic.text.trim()),
            diastolic: int.parse(_diastolic.text.trim()),
          ));
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  void _onEditButton(String id) {
    FocusScope.of(context).unfocus();

    try {
      if (double.parse(_systolic.text.trim()) > 250 ||
          double.parse(_diastolic.text.trim()) < 50 ||
          double.parse(_systolic.text.trim()) < 50 ||
          double.parse(_diastolic.text.trim()) > 250) {
        throw Exception();
      }
      context.read<BloodPressureBlocBloc>().add(
            EditBloodPressureEvent(
                unit: dropDownValue,
                systolic: int.parse(_systolic.text.trim()),
                diastolic: int.parse(_diastolic.text.trim()),
                updatedAt: createdDate,
                createdAt: createdDate,
                id: id),
          );
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  String dropDownValue = 'mm/hg';

  final TextEditingController _systolic = TextEditingController();
  final TextEditingController _diastolic = TextEditingController();
  DateTime createdDate = DateTime.now();
  String? id = null;
  @override
  void initState() {
    super.initState();
    if (widget.bloodPressureEntity != null) {
      _systolic.text = widget.bloodPressureEntity!.systolic.toString();
      _diastolic.text = widget.bloodPressureEntity!.diastolic.toString();
      createdDate = widget.bloodPressureEntity!.createdAt;
      id = widget.bloodPressureEntity!.id;
    }
  }

  @override
  Widget build(BuildContext context) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return Padding(
          padding:
              EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.only(left: 20, right: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    TextButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: Text('cancel'.tr(),
                            style:
                                GoogleFonts.inter(color: ThemeColors.primary))),
                    id == null
                        ? TextButton(
                            onPressed: _onAddButton,
                            child: BlocBuilder<BloodPressureBlocBloc,
                                BloodPressureBlocState>(
                              builder: (context, state) {
                                if (state is AddBloodPressureLoadingState) {
                                  return const CircularProgressIndicator(
                                    color: ThemeColors.primary,
                                  );
                                } else {
                                  return Text('add'.tr(),
                                      style: GoogleFonts.inter(
                                          color: ThemeColors.primary));
                                }
                              },
                            ))
                        : TextButton(
                            onPressed: () => _onEditButton(id!),
                            child: BlocBuilder<BloodPressureBlocBloc,
                                BloodPressureBlocState>(
                              builder: (context, state) {
                                if (state is EditBloodPressureLoadingState) {
                                  return const CircularProgressIndicator(
                                    color: ThemeColors.primary,
                                  );
                                } else {
                                  return Text('edit'.tr(),
                                      style: GoogleFonts.inter(
                                          color: ThemeColors.primary));
                                }
                              },
                            )),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.all(20),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                    color: const Color(0XFFEBEBEB),
                    borderRadius: BorderRadius.circular(20)),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'date'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Colors.black45),
                        ),
                        Container(
                          padding: const EdgeInsets.all(2),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(6),
                              color: Colors.white54),
                          child: TextButton(
                            onPressed: () async {
                              createdDate = (await showDatePicker(
                                context: context,
                                initialDate: createdDate,
                                firstDate: DateTime(2020),
                                lastDate: DateTime.now(),
                              ))!;
                              setState(() {});
                            },
                            child: Text(DateFormat.yMMMd().format(createdDate),
                                style: GoogleFonts.inter(
                                    color: Colors.black45,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ],
                    ),
                    const Divider(
                      color: Colors.white,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          'unit'.tr(),
                          style: GoogleFonts.inter(
                              fontWeight: FontWeight.w500,
                              fontSize: 15,
                              color: Colors.black45),
                        ),
                        Text(
                          'mm/hg',
                          style: GoogleFonts.inter(
                              color: Colors.black45,
                              fontSize: 15,
                              fontWeight: FontWeight.w500),
                        )
                      ],
                    ),
                    const Divider(
                      color: Colors.white,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('systolic'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black45)),
                        SizedBox(
                          height: 40,
                          width: 80,
                          child: TextField(
                            controller: _systolic,
                            keyboardType: TextInputType.number,
                            cursorColor: ThemeColors.primary,
                            decoration: InputDecoration(
                              fillColor: ThemeColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide:
                                    const BorderSide(color: Colors.black),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: ThemeColors.primary),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: Colors
                                        .black), // Set the border color here
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    Divider(
                      color: Colors.white,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('diastolic'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black45)),
                        SizedBox(
                          height: 40,
                          width: 80,
                          child: TextField(
                            controller: _diastolic,
                            keyboardType: TextInputType.number,
                            cursorColor: ThemeColors.primary,
                            decoration: InputDecoration(
                              fillColor: ThemeColors.primary,
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(5),
                                borderSide:
                                    const BorderSide(color: Colors.black),
                              ),
                              focusedBorder: const OutlineInputBorder(
                                borderSide:
                                    BorderSide(color: ThemeColors.primary),
                              ),
                              enabledBorder: const OutlineInputBorder(
                                borderSide: BorderSide(
                                    color: Colors
                                        .black), // Set the border color here
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 50,
              )
            ],
          ));
    });
  }
}
