import 'dart:convert';
import 'dart:io';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/colors.dart';
// import 'package:adot_mobile/core/utils/audio_services.dart';
import 'package:adot_mobile/core/utils/image_services.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';

import 'package:adot_mobile/features/journaling/presentation/widget/journal_save_button.dart';
// import 'package:adot_mobile/features/authentication/presentation/widgets/custom_text_input.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/journal_input_field.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/journal_modal.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/text_editing_withMarkup.dart';
import 'package:animations/animations.dart';
import 'package:easy_localization/easy_localization.dart';
// import 'package:audio_waveforms/audio_waveforms.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
// import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';
// import 'package:just_audio/just_audio.dart';
// import 'package:record/record.dart';

class JournalPage extends StatefulWidget {
  const JournalPage({Key? key}) : super(key: key);

  @override
  State<JournalPage> createState() => _JournalPageState();
}

class _JournalPageState extends State<JournalPage> {
  // final record = AudioRecorder();
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();

  final ImageService _imageService =
      ImageService(); // Instantiate your ImageService
  // final AudioService audioService = AudioService();
  bool showPlayer = false;
  String? audioPath;
  // RecorderController audiocontroller = RecorderController();
  List<String> _imageFiles = [];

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
        title: Text("pickAnImage".tr(), style: GoogleFonts.inter()),
        content: Text("selectImageFromGalleryOrCamera".tr(),
            style: GoogleFonts.inter()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, ImageSource.gallery),
            child: Text("gallery".tr(),
                style: GoogleFonts.inter(color: ThemeColors.primary)),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, ImageSource.camera),
            child: Text(
              "camera".tr(),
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
      _imageFiles.add(pickedImage.path);
    });
  }

  @override
  void initState() {
    super.initState();
  }

  QuillController _controller = QuillController.basic();
  @override
  Widget build(BuildContext context) {
    return BlocListener<JournalBloc, JournalState>(
      listener: (context, state) {
        if (state is AddJournalFailedState) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text("unableToUpload".tr())));
        }
        if (state is AddJournalSuccessState) {
          showModal(
            configuration: FadeScaleTransitionConfiguration(),
            context: context,
            builder: (context) => JournalModal(),
          );
          titleController.text = '';
          contentController.text = '';
          _controller.clear();
          _imageFiles = [];
        }
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          backgroundColor: Colors.white,
          // toolbarHeight: 100,
          foregroundColor: Colors.black,
          centerTitle: true,
          title: Text("journal".tr()),
          leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.arrow_back)),
        ),
        body: SingleChildScrollView(
          child: Container(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "reflectOnToday".tr(),
                    style: GoogleFonts.inter(
                        fontSize: 32, fontWeight: FontWeight.w300),
                  ),
                  JournalTextInput(
                    maxLines: 1,
                    headerText: "whatAGreatDay".tr(),
                    isRequired: true,
                    hintText: "whatAGreatDay".tr(),
                    textEditingController: titleController,
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: borderColor, // Border color
                        width: 1.0, // Border width
                      ),
                    ),
                    child: Column(
                      verticalDirection: VerticalDirection.up,
                      children: [
                        _imageFiles.isEmpty
                            ? Container()
                            : Wrap(
                                children: _imageFiles.map((image) {
                                  return Stack(
                                    children: [
                                      Container(
                                        height: 140,
                                        width: 150,
                                        child: Center(
                                          child: Container(
                                              height: 120,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Image.file(File(image),
                                                  fit: BoxFit.cover)),
                                        ),
                                      ),
                                      Positioned(
                                        top: -8,
                                        right: -8,
                                        child: IconButton(
                                            onPressed: () {
                                              setState(() {
                                                _imageFiles.remove(image);
                                              });
                                            },
                                            icon: Icon(
                                              Icons.cancel,
                                              color: textColor,
                                            )),
                                      )
                                    ],
                                  );
                                }).toList(),
                              ),
                        Padding(
                          padding: const EdgeInsets.all(10.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: 8.0,
                                  ),
                                  child: MarkUpTextWidget(
                                    isEditing: true,
                                    controller: _controller,
                                  ),
                                ),
                              ),
                              SizedBox(width: 15),
                              Column(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      onCameraPressed();
                                    },
                                    child: Icon(Icons.camera_alt),
                                  ),
                                  SizedBox(
                                    height: 5,
                                  )
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  JournalSaveButton(buttonText: 'save'.tr(), onPressed: onSave)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  void onSave() {
    if (titleController.text == '' &&
        _controller.document.toPlainText().trim().isEmpty &&
        _imageFiles.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: ThemeColors.primary,
          content: Text("fieldsMustNotBeEmpty".tr()),
        ),
      );
      return;
    }
    context.read<JournalBloc>().add(
          AddJournalEvent(
              title: titleController.text,
              content: jsonEncode(_controller.document.toDelta().toJson()),
              image: _imageFiles),
        );
    print(_controller.document.toDelta().toString());
  }
}
