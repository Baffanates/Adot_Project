import 'dart:io';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/constants.dart';
import 'package:adot_mobile/core/routes/route_names.dart';
import 'package:adot_mobile/core/utils/validations.dart';

import 'package:adot_mobile/features/settings/domain/usecases/update_user_profile_usecase.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/account_bloc/account_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/account_settings_button_widget.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/language_dropdown.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/setting_divider.dart';

import 'package:adot_mobile/features/settings/presentation/widgets/profile_picture_widget.dart';
import 'package:adot_mobile/features/settings/presentation/widgets/settings_info_widget.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart' as intl;

class AccountSettings extends StatefulWidget {
  AccountSettings({
    super.key,
  });

  TextEditingController firstNameController = TextEditingController();
  TextEditingController lastNameController = TextEditingController();

  String? profileImage;
  DateTime? lastMenstrualCycle;
  DateTime? firstUltraSoundDate;
  TextEditingController gestationalAgeController = TextEditingController();
  String? bloodType;
  DateTime? dueDate;
  String? email;
  String? phoneNumber;

  @override
  State<AccountSettings> createState() => _AccountSettingsState();
}

class _AccountSettingsState extends State<AccountSettings> {
  bool editingMode = false;
  final formKey = GlobalKey<FormState>();

  Future<void> _selectDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime lastDate = currentDate.add(Duration(days: 30 * 9));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.dueDate ?? DateTime.now(),
      firstDate: currentDate,
      lastDate: lastDate,
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != widget.dueDate) {
      setState(() {
        widget.dueDate = picked;
      });
    }
  }

  Future<void> _selectWeek(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = currentDate.subtract(Duration(days: 30 * 9));

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.dueDate ?? DateTime.now(),
      firstDate: firstDate,
      lastDate: DateTime.now(),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != widget.dueDate) {
      setState(() {
        widget.lastMenstrualCycle = picked;
      });
    }
  }

  Future<void> _selectFirstUltraSoundDate(BuildContext context) async {
    DateTime currentDate = DateTime.now();
    DateTime firstDate = currentDate.subtract(Duration(days: 30 * 9));
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: widget.firstUltraSoundDate ?? DateTime.now(),
      firstDate: widget.lastMenstrualCycle ?? firstDate,
      lastDate: DateTime.now(),
      locale: Locale('en', 'US'),
    );
    if (picked != null && picked != widget.firstUltraSoundDate) {
      setState(() {
        widget.firstUltraSoundDate = picked;
      });
    }
  }

  void goToSignUp() {
    context.go(RouteNames.signupRoute);
  }

  void _showInfoDialog(context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text("deleteAccount".tr()),
          content: Text(
            'deleteAccountHeader'.tr(),
          ),
          actions: [
            TextButton(
              onPressed: () {
                context.read<AccountBloc>().add(DeleteAccountEvent());
                Navigator.of(context).pop();
                goToSignUp();

                /// Close the dialog
              },
              child: Text("yes".tr()),
            ),
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: Text("no".tr()),
            ),
          ],
        );
      },
    );
  }

  Future<File?> pickImage(ImageSource source) async {
    // Create an ImagePicker object.
    final ImagePicker imagePicker = ImagePicker();

    // Pick an image from the gallery or camera.
    final XFile? pickedImage = await imagePicker.pickImage(source: source);

    // If the user canceled the image picker, return null.
    if (pickedImage == null) {
      return null;
    }

    // Return the picked image file.
    return File(pickedImage.path);
  }

  void onCameraPressed() async {
    // Show the user a dialog box with two options: "Gallery" and "Camera".
    final ImageSource? source = await showDialog<ImageSource>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text("pickImage".tr()),
        content: Text("selectImage".tr()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, ImageSource.gallery),
            child: Text('gallery'.tr(),
                style: GoogleFonts.inter(color: ThemeColors.primary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, ImageSource.camera),
            child: Text(
              'camera'.tr(),
              style: GoogleFonts.inter(color: ThemeColors.primary),
            ),
          ),
        ],
      ),
    );

    // If the user canceled the image picker, return.
    if (source == null) {
      return;
    }

    // Pick an image from the gallery or camera.
    final File? pickedImage = await pickImage(source);

    // If the user canceled the image picker, return.
    if (pickedImage == null) {
      return;
    }

    // Display the picked image to the user.
    setState(() {
      widget.profileImage = pickedImage.path;
    });
  }

  Future<void> _onRefresh() async {
    context.read<SettingBloc>().add(GetSettingEvent());
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.width;
    return RefreshIndicator(
      onRefresh: _onRefresh,
      child: BlocConsumer<SettingBloc, SettingState>(
          listener: (context, state) {},
          builder: (context, state) {
            if (state is SettingLoaded) {
              if (!editingMode) {
                // Assign values to your widget properties when the state is loaded
                widget.profileImage = state.profileImage;
                widget.lastMenstrualCycle = state.lastMenstrualCycle;
                widget.bloodType = state.bloodType;
                widget.dueDate = state.dueDate;
                widget.firstUltraSoundDate = state.firstUltraSoundDate;
                widget.email = state.email;
                widget.phoneNumber = state.phoneNumber;
                widget.firstNameController.text = state.firstName ?? '';
                widget.lastNameController.text = state.lastName ?? '';
                if (state.gestationalAge != null) {
                  widget.gestationalAgeController.text =
                      state.gestationalAge.toString();
                }
              }
              return Scaffold(
                backgroundColor: Colors.grey.shade100,
                appBar: AppBar(
                    scrolledUnderElevation: 0,
                    actions: [
                      TextButton(
                        onPressed: () {
                          if (!editingMode) {
                            setState(() {
                              editingMode = true;
                            });
                          } else {
                            if (formKey.currentState!.validate()) {
                              context.read<SettingBloc>().add(
                                  UpdateSettingEvent(UserParams(
                                      bloodType: widget.bloodType,
                                      dueDate: widget.dueDate,
                                      firstName:
                                          widget.firstNameController.text,
                                      firstUltraSoundDate:
                                          widget.firstUltraSoundDate,
                                      lastMenstrualCycle:
                                          widget.lastMenstrualCycle,
                                      lastName: widget.lastNameController.text,
                                      profileImage: widget.profileImage,
                                      gestationalAge: widget
                                                  .gestationalAgeController
                                                  .text !=
                                              ''
                                          ? int.parse(widget
                                              .gestationalAgeController.text)
                                          : null)));
                              setState(() {
                                editingMode = false;
                              });
                            }
                          }
                        },
                        child: Text(
                          editingMode ? "save".tr() : "edit".tr(),
                          style: GoogleFonts.inter(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                              color: ThemeColors.primary),
                        ),
                      )
                    ],
                    centerTitle: true,
                    title: Text("accountSettings".tr()),
                    leading: IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () {
                        context.pop();
                      },
                    )),
                body: SingleChildScrollView(
                    child: Form(
                  key: formKey,
                  child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 15),
                      child: Column(
                        children: [
                          ProfilePictureWidget(
                              width: height * 0.4,
                              height: height * 0.4,
                              image: widget.profileImage ?? '',
                              color: Colors.grey),
                          const SizedBox(
                            height: 10,
                          ),
                          if (editingMode)
                            TextButton(
                              onPressed: onCameraPressed,
                              child: Text(
                                "editPhoto".tr(),
                                style: GoogleFonts.inter(
                                    color: Color(
                                      0xffD980A6,
                                    ),
                                    fontSize: 17),
                              ),
                            ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 20),
                            color: Colors.white,
                            child: Column(
                              children: [
                                SettingInfo(
                                  controller: widget.firstNameController,
                                  leadingText: "firstNameLabel".tr(),
                                  infoText: widget.firstNameController.text,
                                  isEnabled: editingMode,
                                  textInputType: TextInputType.text,
                                  validation: validateFirstName,
                                ),
                                const CustomDivider(),
                                SettingInfo(
                                  controller: widget.lastNameController,
                                  leadingText: "lastNameLabel".tr(),
                                  infoText: widget.lastNameController.text,
                                  isEnabled: editingMode,
                                  textInputType: TextInputType.text,
                                  validation: validateLastName,
                                ),
                                const CustomDivider(),
                                Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 5),
                                  child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "email".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        Text(
                                          widget.email ?? '',
                                          style: GoogleFonts.inter(
                                              color: Colors.grey, fontSize: 17),
                                        ),
                                      ]),
                                ),
                                const CustomDivider(),
                                Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "phone".tr(),
                                        style: GoogleFonts.inter(
                                            color: Colors.black, fontSize: 17),
                                      ),
                                      Text(
                                        widget.phoneNumber ?? '',
                                        style: GoogleFonts.inter(
                                            color: Colors.grey, fontSize: 17),
                                      ),
                                    ]),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 20),
                            color: Colors.white,
                            child: Column(
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "bloodType".tr(),
                                      style: GoogleFonts.inter(
                                          color: Colors.black, fontSize: 17),
                                    ),
                                    DropdownButton(
                                        items:
                                            bloodTypes.map((String bloodType) {
                                          return DropdownMenuItem<String>(
                                            value: bloodType,
                                            child: Text(bloodType),
                                          );
                                        }).toList(),
                                        value: widget.bloodType,
                                        onChanged: editingMode
                                            ? (String? newValue) {
                                                setState(() {
                                                  widget.bloodType = newValue!;
                                                });
                                              }
                                            : null),
                                  ],
                                ),
                                const CustomDivider(),
                                Container(
                                  margin: EdgeInsets.symmetric(vertical: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "lastMensturation".tr(),
                                        style: GoogleFonts.inter(
                                            color: Colors.black, fontSize: 17),
                                      ),
                                      GestureDetector(
                                        onTap: editingMode
                                            ? () => _selectWeek(context)
                                            : null,
                                        child: Text(
                                          widget.lastMenstrualCycle != null
                                              ? intl.DateFormat.yMMMd().format(
                                                  widget.lastMenstrualCycle!)
                                              : '-----',
                                          style: GoogleFonts.inter(
                                            color: Colors.grey,
                                            fontSize: 16,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const CustomDivider(),
                                Container(
                                  margin: EdgeInsets.symmetric(vertical: 5),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        "firstUltraSoundDateNoneOptional".tr(),
                                        style: GoogleFonts.inter(
                                            color: Colors.black, fontSize: 17),
                                      ),
                                      GestureDetector(
                                        onTap: editingMode
                                            ? () => _selectFirstUltraSoundDate(
                                                context)
                                            : null,
                                        child: Text(
                                          widget.firstUltraSoundDate != null
                                              ? intl.DateFormat.yMMMd().format(
                                                  widget.firstUltraSoundDate!)
                                              : '-----',
                                          style: GoogleFonts.inter(
                                            color: Colors.grey,
                                            fontSize: 16,
                                          ),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const CustomDivider(),
                                SettingInfo(
                                  controller: widget.gestationalAgeController,
                                  leadingText:
                                      "gestationalAgeNoneOptional".tr(),
                                  infoText:
                                      widget.gestationalAgeController.text,
                                  isEnabled: editingMode,
                                  textInputType: TextInputType.number,
                                  validation: validateWeek,
                                ),
                                const CustomDivider(),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      "dueDate".tr(),
                                      style: GoogleFonts.inter(
                                          color: Colors.black, fontSize: 17),
                                    ),
                                    GestureDetector(
                                      onTap: editingMode
                                          ? () => _selectDate(context)
                                          : null,
                                      child: Text(
                                        widget.dueDate != null
                                            ? intl.DateFormat.yMMMd()
                                                .format(widget.dueDate!)
                                            : '-----',
                                        style: GoogleFonts.inter(
                                          color: Colors.grey,
                                          fontSize: 17,
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 25, vertical: 20),
                              color: Colors.white,
                              child: LanguageDropdown()),
                          const SizedBox(
                            height: 30,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 25, vertical: 20),
                            color: Colors.white,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AccountSettingsButton(
                                  icon: Icons.logout,
                                  text: "logout".tr(),
                                  onTap: () {
                                    context
                                        .read<AccountBloc>()
                                        .add(LogOutAccountEvent());
                                    context.go(RouteNames.signupRoute);
                                  },
                                ),
                                const CustomDivider(),
                                AccountSettingsButton(
                                  icon: Icons.delete,
                                  text: "deleteAccount".tr(),
                                  onTap: () {
                                    _showInfoDialog(context);
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      )),
                )),
              );
            }
            return Scaffold(
                appBar: AppBar(
                  title: Text("accountSettings".tr()),
                  centerTitle: true,
                  leading: IconButton(
                    icon: const Icon(Icons.arrow_back),
                    onPressed: () {
                      context.pop();
                    },
                  ),
                ),
                body: SingleChildScrollView(
                    child: Form(
                        key: formKey,
                        child: Container(
                          padding: const EdgeInsets.symmetric(vertical: 15),
                          child: Column(
                            children: [
                              ProfilePictureWidget(
                                  width: height * 0.4,
                                  height: height * 0.4,
                                  image: '',
                                  color: Colors.grey),
                              const SizedBox(
                                height: 10,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 20),
                                color: Colors.white,
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "firstNameLabel".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        const SizedBox(),
                                      ],
                                    ),
                                    const CustomDivider(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "lastNameLabel".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        const SizedBox(),
                                      ],
                                    ),
                                    const CustomDivider(),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5),
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              "email".tr(),
                                              style: GoogleFonts.inter(
                                                  color: Colors.black,
                                                  fontSize: 17),
                                            ),
                                            const SizedBox()
                                          ]),
                                    ),
                                    const CustomDivider(),
                                    Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            "phone".tr(),
                                            style: GoogleFonts.inter(
                                                color: Colors.black,
                                                fontSize: 17),
                                          ),
                                          const SizedBox()
                                        ]),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 20),
                                color: Colors.white,
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "bloodType".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        const SizedBox(),
                                      ],
                                    ),
                                    const CustomDivider(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "lastMensturation".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        const SizedBox(),
                                      ],
                                    ),
                                    const CustomDivider(),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          "dueDate".tr(),
                                          style: GoogleFonts.inter(
                                              color: Colors.black,
                                              fontSize: 17),
                                        ),
                                        const SizedBox()
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 20),
                                color: Colors.white,
                                child: LanguageDropdown(),
                              ),
                              const SizedBox(
                                height: 30,
                              ),
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 25, vertical: 20),
                                color: Colors.white,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    AccountSettingsButton(
                                      icon: Icons.logout,
                                      text: "logout".tr(),
                                      onTap: () {
                                        context
                                            .read<AccountBloc>()
                                            .add(LogOutAccountEvent());
                                        context.go(RouteNames.signupRoute);
                                      },
                                    ),
                                    const CustomDivider(),
                                    AccountSettingsButton(
                                      icon: Icons.delete,
                                      text: "deleteAccount".tr(),
                                      onTap: () {
                                        _showInfoDialog(context);
                                      },
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ))));
          }),
    );
  }
}
