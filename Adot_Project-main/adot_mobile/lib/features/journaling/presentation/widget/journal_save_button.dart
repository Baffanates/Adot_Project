import 'package:adot_mobile/core/colors/colors.dart';
import 'package:adot_mobile/features/journaling/presentation/bloc/journal_bloc/journal_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';

/// Journal Save Button

class JournalSaveButton extends StatefulWidget {
  JournalSaveButton({
    super.key,
    required this.buttonText,
    required this.onPressed,
  });
  final String buttonText;
  final Function onPressed;

  @override
  State<JournalSaveButton> createState() => _JournalSaveButtonState();
}

class _JournalSaveButtonState extends State<JournalSaveButton> {
  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: () => widget.onPressed(),
      style: ButtonStyle(
        backgroundColor: MaterialStateProperty.all<Color>(ThemeColors.primary),
        minimumSize: MaterialStateProperty.all<Size>(
          const Size(double.infinity, 50.0), // Width and height of the button
        ),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(10.0), // Adjust the radius as needed
          ),
        ),
      ),
      child: BlocBuilder<JournalBloc, JournalState>(
        builder: (context, state) {
          if (state is AddJournalLoadingState) {
            return CircularProgressIndicator(
              color: Colors.white,
            );
          }
          return Text(
            widget.buttonText,
            style: GoogleFonts.inter(color: Colors.white),
          );
        },
      ),
    );
  }
}
