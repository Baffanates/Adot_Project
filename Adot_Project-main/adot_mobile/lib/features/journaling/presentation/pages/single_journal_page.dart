import 'dart:convert';
import 'dart:io';

import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/core/constants/colors.dart';
import 'package:adot_mobile/core/utils/image_services.dart';
import 'package:adot_mobile/features/journaling/domain/entity/journal_entity.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/get_all_journal/get_all_journal_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/journal_input_field.dart';
import 'package:adot_mobile/features/journaling/presentation/widget/text_editing_withMarkup.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_quill/flutter_quill.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:image_picker/image_picker.dart';

class SingleJournalPage extends StatefulWidget {
  JournalEntity journal;
  SingleJournalPage({required this.journal, super.key});

  @override
  State<SingleJournalPage> createState() => _SingleJournalPageState();
}

class _SingleJournalPageState extends State<SingleJournalPage> {
  TextEditingController titleController = TextEditingController();
  TextEditingController contentController = TextEditingController();
  bool isEditing = false;
  final ImageService _imageService = ImageService();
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
            child: Text(
              'gallery'.tr(),
              style: GoogleFonts.inter(color: ThemeColors.primary),
            ),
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
      _imageFiles.add(pickedImage.path);
    });
  }

  QuillController _controller = QuillController.basic();
  @override
  void initState() {
    titleController.text = widget.journal.title;
    contentController.text = widget.journal.content;
    _controller.document =
        Document.fromJson(jsonDecode(widget.journal.content));
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<JournalBloc, JournalState>(
      listener: (context, state) {
        if (state is EditJournalSuccessState) {
          widget.journal = state.journalEntity;
          _imageFiles = [];
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("journalsEdited".tr()),
            backgroundColor: ThemeColors.primary,
          ));
          setState(() {
            isEditing = false;
          });
          context.read<GetAllJournalBloc>().add(GetAllJournalEventImp());
        }
        if (state is EditJournalFailedState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("unableToEditJournal".tr()),
            backgroundColor: ThemeColors.primary,
          ));
          isEditing = true;
        }
        if (state is DeleteJournalSuccessState) {
          context.read<GetAllJournalBloc>().add(GetAllJournalEventImp());
          context.pop();
        }
        if (state is DeleteJournalFailedState) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(
            content: Text("unableToDeleteJournal".tr()),
            // backgroundColor: Colors.red,
          ));
        }
      },
      child: Scaffold(
          backgroundColor: Color(0xFFF5F5F5),
          appBar: AppBar(
            backgroundColor: Color(0xFFF5F5F5),
            leading: IconButton(
              icon: Icon(Icons.arrow_back),
              onPressed: () {
                context.pop();
              },
            ),
            title: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.journal.title,
                  style: appbarTitle,
                ),
              ],
            ),
            actions: [],
          ),
          body: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  Align(
                    alignment: Alignment.topRight,
                    child: isEditing
                        ? BlocBuilder<JournalBloc, JournalState>(
                            builder: (context, state) {
                              if (state is EditJournalLoadingState) {
                                return CircularProgressIndicator(
                                  color: textColor,
                                  strokeWidth: 2,
                                );
                              }
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  IconButton(
                                    color: textColor,
                                    onPressed: () {
                                      setState(() {
                                        isEditing = false;
                                      });
                                    },
                                    icon: Icon(Icons.cancel),
                                  ),
                                  SizedBox(
                                    width: 10,
                                  ),
                                  IconButton(
                                    color: textColor,
                                    onPressed: () {
                                      isEditing = false;
                                      context.read<JournalBloc>().add(
                                          EditJournalEvent(
                                              title: titleController.text,
                                              content: jsonEncode(_controller
                                                  .document
                                                  .toDelta()
                                                  .toJson()),
                                              id: widget.journal.id,
                                              image: _imageFiles,
                                              imageArray:
                                                  widget.journal.imageArray));
                                    },
                                    icon: Icon(Icons.done),
                                  ),
                                ],
                              );
                            },
                          )
                        : BlocBuilder<JournalBloc, JournalState>(
                            builder: (context, state) {
                              if (state is DeleteJournalLoadingState) {
                                return CircularProgressIndicator(
                                  color: textColor,
                                  strokeWidth: 2,
                                );
                              }
                              return Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  TextButton(
                                    onPressed: () {
                                      context.read<JournalBloc>().add(
                                            DeleteJournalEvent(
                                                id: widget.journal.id!),
                                          );
                                    },
                                    child: Text(
                                      'delete'.tr(),
                                      style: GoogleFonts.inter(
                                          color: ThemeColors.primary),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  TextButton(
                                    child: Text(
                                      'edit'.tr(),
                                      style: GoogleFonts.inter(
                                          color: ThemeColors.primary),
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        isEditing = true;
                                      });
                                    },
                                  ),
                                ],
                              );
                            },
                          ),
                  ),
                  JournalTextInput(
                      isEditingMode: isEditing,
                      maxLines: 1,
                      headerText: "whatAGreatDay".tr(),
                      isRequired: true,
                      hintText: "whatAGreatDay".tr(),
                      textEditingController: titleController),
                  SizedBox(
                    height: 20,
                  ),
                  Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(10)),
                    child: Column(
                        verticalDirection: VerticalDirection.up,
                        children: [
                          // TextField(
                          //   controller: contentController,
                          //   maxLines: 15,
                          //   enabled: isEditing,
                          //   decoration: InputDecoration(
                          //     contentPadding: EdgeInsets.all(10.0),
                          //     hintText: "enterText".tr(),
                          //     focusColor: Colors.white,
                          //     border: InputBorder.none,
                          //     enabledBorder: InputBorder.none,
                          //     focusedBorder: InputBorder.none,
                          //     filled: true,
                          //     fillColor: Colors.white,
                          //   ),
                          // ),

                          //image part
                          ImageForNetwork(),
                          _imageFiles.isEmpty
                              ? Container()
                              : imageForPicker(context),
                          Padding(
                              padding: const EdgeInsets.all(10.0),
                              child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: Padding(
                                        padding: const EdgeInsets.all(16.0),
                                        child: MarkUpTextWidget(
                                            isEditing: isEditing,
                                            controller: _controller),
                                      ),
                                    ),
                                    Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            isEditing
                                                ? onCameraPressed()
                                                : null;
                                          },
                                          child: Icon(
                                            Icons.camera_alt,
                                            color: isEditing
                                                ? Colors.black
                                                : Colors.transparent,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 7,
                                        )
                                      ],
                                    ),
                                  ]))
                        ]),
                  )
                ],
              ),
            ),
          )),
    );
  }

  Widget showImageDialog(String imagePath) {
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        height: MediaQuery.of(context).size.height * .5,
        child: imagePath.startsWith('http')
            ? CachedNetworkImage(
                imageUrl: imagePath,
              )
            : Image.file(
                File(imagePath),
              ),
      ),
    );
  }

  Wrap imageForPicker(context) {
    return Wrap(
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
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: GestureDetector(
                        onTap: () {
                          showDialog(
                              context: context,
                              builder: (context) => showImageDialog(image));
                        },
                        child: Image.file(File(image), fit: BoxFit.cover))),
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
    );
  }

  Wrap ImageForNetwork() {
    return Wrap(
      children: widget.journal.imageArray!.map((image) {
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
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: GestureDetector(
                      onTap: () {
                        showDialog(
                            context: context,
                            builder: (context) => showImageDialog(image));
                      },
                      child: CachedNetworkImage(
                        imageUrl: image,
                        fit: BoxFit.cover,
                      ),
                    )),
              ),
            ),
            isEditing
                ? Positioned(
                    top: -8,
                    right: -8,
                    child: IconButton(
                        onPressed: () {
                          setState(() {
                            widget.journal.imageArray!.remove(image);
                          });
                        },
                        icon: Icon(
                          Icons.cancel,
                          color: textColor,
                        )),
                  )
                : const SizedBox(),
          ],
        );
      }).toList(),
    );
  }
}
