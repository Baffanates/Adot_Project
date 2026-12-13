import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/vitals/domain/entities/sugar_level_entity.dart';
import 'package:adot_mobile/features/vitals/presentation/bloc/sugar_level_bloc/sugar_bloc_bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';

class SugarModal extends StatefulWidget {
  final SugarLevelEntity? entity;
  const SugarModal({this.entity, super.key});

  @override
  State<SugarModal> createState() => _SugarModalState();
}

class _SugarModalState extends State<SugarModal> {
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
      if (double.parse(_sugarTextController.text.trim()) > 250 ||
          double.parse(_sugarTextController.text.trim()) < 50) {
        throw Exception();
      }
      context.read<SugarBlocBloc>().add(AddSugarLevelEvent(
            unit: 'mg/dL',
            value: double.parse(_sugarTextController.text.trim()).toInt(),
            createdAt: createdDate,
          ));
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  void _onEditButton(String id) {
    FocusScope.of(context).unfocus();
    try {
      if (double.parse(_sugarTextController.text.trim()) > 250 ||
          double.parse(_sugarTextController.text.trim()) < 50) {
        throw Exception();
      }
      context.read<SugarBlocBloc>().add(
            EditSugarLevelEvent(
                unit: 'mg/dL',
                updatedAt: createdDate,
                createdAt: createdDate,
                value: double.parse(_sugarTextController.text.trim()).toInt(),
                id: id),
          );
    } catch (e) {
      showScaffoldErrorMessage();
    }
  }

  final TextEditingController _sugarTextController = TextEditingController();
  void initState() {
    if (widget.entity != null) {
      _sugarTextController.text = widget.entity!.value.toString();
      id = widget.entity!.id;
      createdDate = widget.entity!.createdAt;
    }
    super.initState();
  }

  @override
  void dispose() {
    _sugarTextController.dispose();
    super.dispose();
  }

  String? id = null;

  DateTime createdDate = DateTime.now();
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
                            child: BlocBuilder<SugarBlocBloc, SugarBlocState>(
                              builder: (context, state) {
                                if (state is AddSugarLevelLoadingState) {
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
                            child: BlocBuilder<SugarBlocBloc, SugarBlocState>(
                              builder: (context, state) {
                                if (state is EditSugarLevelLoadingState) {
                                  return const CircularProgressIndicator(
                                    color: ThemeColors.primary,
                                  );
                                } else {
                                  return Text('edit'.tr());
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
                          'mg/dL',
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
                        Text('value'.tr(),
                            style: GoogleFonts.inter(
                                fontWeight: FontWeight.w500,
                                fontSize: 15,
                                color: Colors.black45)),
                        SizedBox(
                          height: 40,
                          width: 80,
                          child: TextField(
                            controller: _sugarTextController,
                            keyboardType: TextInputType.number,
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
