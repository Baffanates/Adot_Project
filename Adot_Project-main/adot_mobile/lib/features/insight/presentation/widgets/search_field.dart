import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

// ignore: must_be_immutable

class SearchField extends StatefulWidget {
  SearchField({Key? key, required this.onChanged, required this.textController})
      : super(key: key);
  final Function(String) onChanged;
  TextEditingController textController;

  @override
  _SearchFieldState createState() => _SearchFieldState();
}

class _SearchFieldState extends State<SearchField> {
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 10),
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      child: TextFormField(
        controller: widget.textController,
        onChanged: (e) {
          setState(() {
            // Update the text controller and call the onChanged callback
            widget.onChanged(e);
          });
        },
        decoration: InputDecoration(
          hintText: "searchInsights".tr(),
          hintStyle:
              GoogleFonts.inter(color: Color.fromRGBO(140, 138, 138, 100)),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: const BorderSide(
              color: ThemeColors.primary,
            ),
          ),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(30.0),
            borderSide: const BorderSide(
              color: Color.fromRGBO(140, 138, 138, 100),
              width: 0.1,
            ),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16),
          prefixIcon: const Icon(Icons.search),
          suffixIcon: widget.textController.text.isNotEmpty
              ? IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    setState(() {
                      widget.textController.clear();
                      // Clear the text and call the onChanged callback with an empty string
                      widget.onChanged('');
                    });
                  },
                )
              : null, // Set suffixIcon to null when there is no text
        ),
      ),
    );
  }
}
