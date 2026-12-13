import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_quill/flutter_quill.dart';

class MarkUpTextWidget extends StatelessWidget {
  QuillController controller;
  final _editorFocusNode = FocusNode();
  final _editorScrollController = ScrollController();
  bool isEditing;
  MarkUpTextWidget(
      {required this.controller, required this.isEditing, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.6,
      child: Column(
        children: [
          Expanded(
            child: QuillEditor.basic(
              scrollController: _editorScrollController,
              focusNode: _editorFocusNode,
              configurations: QuillEditorConfigurations(
                  controller: controller,
                  checkBoxReadOnly: !isEditing,
                  placeholder: 'enterText'.tr()),
            ),
          ),
          isEditing
              ? QuillToolbar.simple(
                  configurations: QuillSimpleToolbarConfigurations(
                      controller: controller,
                      multiRowsDisplay: false,
                      decoration: const BoxDecoration(color: Colors.white),
                      sharedConfigurations: const QuillSharedConfigurations(
                        locale: Locale('en'),
                      ),
                      showFontFamily: false,
                      showFontSize: false,
                      showUndo: false,
                      showRedo: false,
                      showSuperscript: false,
                      showSubscript: false,
                      showSearchButton: false,
                      showClearFormat: false,
                      showLink: false,
                      showCodeBlock: false,
                      showQuote: false,
                      showDirection: false,
                      showIndent: false,
                      showInlineCode: false),
                )
              // ? QuillToolbar(
              //     configurations: QuillToolbarConfigurations(

              //     ),
              //   )
              : Container(),
        ],
      ),
    );
  }
}
