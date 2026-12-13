import 'package:adot_mobile/features/settings/presentation/bloc/setting_bloc/setting_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:adot_mobile/core/constants/app_images.dart';

class AvailableCoin extends StatefulWidget {
  final double size;
  final Color startColor;
  final Color endColor;

  AvailableCoin({
    required this.size,
    required this.startColor,
    required this.endColor,
  });

  @override
  _AvailableCoinState createState() => _AvailableCoinState();
}

class _AvailableCoinState extends State<AvailableCoin> {
  bool _isTextVisible = false; // Added to manage the visibility of the text

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SettingBloc, SettingState>(
      builder: (context, state) {
        if (state is SettingLoaded) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (_isTextVisible) ...[
                // Conditionally display the text
                Text(
                  state.score.toString(),
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 16,
                  ),
                ),
                const SizedBox(width: 3),
              ],
              GestureDetector(
                // Wrap the Container with GestureDetector
                onTap: () {
                  setState(() {
                    _isTextVisible = !_isTextVisible; // Toggle text visibility
                  });
                },
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [
                        widget.startColor,
                        widget.endColor,
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: widget.endColor.withOpacity(0.5),
                        blurRadius: 10,
                        offset: const Offset(1, 1),
                      ),
                    ],
                  ),
                  child: Image.asset(
                    width: 35,
                    height: 35,
                    AppImages.coin,
                  ),
                ),
              ),
              const SizedBox(width: 8),
            ],
          );
        }
        return Container();
      },
    );
  }
}
