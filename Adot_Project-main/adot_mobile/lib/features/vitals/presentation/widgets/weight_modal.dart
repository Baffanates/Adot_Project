import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/vitals/domain/entities/weightEntity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/vital_bloc/vitals_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class WeightModal extends StatefulWidget {
  final WeightEntity? weightEntity;

  WeightModal({this.weightEntity, super.key});

  @override
  State<WeightModal> createState() => _WeightModalState();
}

class _WeightModalState extends State<WeightModal> {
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
      if (double.parse(_weightTextController.text.trim()) > 250 ||
          double.parse(_weightTextController.text.trim()) < 30) {
        throw Exception();
      }
      context.read<VitalsBloc>().add(AddWeightEvent(
          unit: dropDownValue,
          value: double.parse(_weightTextController.text.trim()),
          createdAt: createdDate));
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  void _onEditButton(String id) {
    FocusScope.of(context).unfocus();
    try {
      if (double.parse(_weightTextController.text.trim()) > 250 ||
          double.parse(_weightTextController.text.trim()) < 3) {
        throw Exception();
      }
      context.read<VitalsBloc>().add(
            EditWeightEvent(
                unit: dropDownValue,
                createdAt: createdDate,
                updatedAt: createdDate,
                value: double.parse(_weightTextController.text.trim()),
                id: id),
          );
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  Widget customDropdown(List<String> units) {
    return StatefulBuilder(
        builder: (BuildContext context, StateSetter setState) {
      return DropdownButton(
          value: dropDownValue,
          icon: const Icon(Icons.arrow_drop_down_outlined),
          items: units
              .map<DropdownMenuItem<String>>(
                (unit) => DropdownMenuItem(
                  value: unit,
                  child: Text(
                    unit,
                    style: GoogleFonts.inter(
                        color: Colors.black45,
                        fontSize: 15,
                        fontWeight: FontWeight.w500),
                  ),
                ),
              )
              .toList(),
          onChanged: (value) {
            setState(() {
              dropDownValue = value!;
            });
          });
    });
  }

  String dropDownValue = 'kg';
  List<String> units = ['kg', 'lb'];
  final TextEditingController _weightTextController = TextEditingController();
  DateTime createdDate = DateTime.now();
  String? id;
  void initState() {
    if (widget.weightEntity != null) {
      _weightTextController.text = widget.weightEntity!.unit == 'kg'
          ? widget.weightEntity!.valueKg.toString()
          : widget.weightEntity!.valueLb.toString();
      dropDownValue = widget.weightEntity!.unit;
      createdDate = widget.weightEntity!.createdAt;
      id = widget.weightEntity!.id;
    }
    super.initState();
  }

  @override
  void dispose() {
    _weightTextController.dispose();
    super.dispose();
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
                        child: Text(
                          'cancel'.tr(),
                          style: GoogleFonts.inter(color: ThemeColors.primary),
                        )),
                    id == null
                        ? TextButton(
                            onPressed: _onAddButton,
                            child: BlocBuilder<VitalsBloc, VitalsState>(
                              builder: (context, state) {
                                if (state is AddWeightLoadingState) {
                                  return const CircularProgressIndicator(
                                    color: ThemeColors.primary,
                                  );
                                } else {
                                  return Text(
                                    'add'.tr(),
                                    style:
                                        TextStyle(color: ThemeColors.primary),
                                  );
                                }
                              },
                            ))
                        : TextButton(
                            onPressed: () => _onEditButton(id!),
                            child: BlocBuilder<VitalsBloc, VitalsState>(
                              builder: (context, state) {
                                if (state is EditWeightLoadingState) {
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
                        Text('date'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black45)),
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
                            child: Text(
                              DateFormat.yMMMd().format(createdDate),
                              style: GoogleFonts.inter(
                                  color: Colors.black45,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500),
                            ),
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
                        customDropdown(units)
                      ],
                    ),
                    const Divider(
                      color: Colors.white,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text('value'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black45)),
                        SizedBox(
                          height: 40,
                          width: 80,
                          child: TextField(
                            controller: _weightTextController,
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
                    )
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
