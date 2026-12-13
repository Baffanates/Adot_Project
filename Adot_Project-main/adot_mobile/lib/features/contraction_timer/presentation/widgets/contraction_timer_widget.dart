import 'package:adot_mobile/core/colors/colors.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class ContractionTimerWidget extends StatefulWidget {
  final bool isRunning;
  final VoidCallback toggleButton;

  ContractionTimerWidget({required this.isRunning, required this.toggleButton});

  @override
  _ContractionTimerWidgetState createState() => _ContractionTimerWidgetState();
}

class _ContractionTimerWidgetState extends State<ContractionTimerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200),
    );
    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.9).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeInOut,
      ),
    );
    _animationController.addListener(() {
      setState(() {});
    });
    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _animationController.reverse();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) {
        _animationController.forward();
      },
      onTapUp: (_) {
        _animationController.reverse();
        widget.toggleButton();
      },
      onTapCancel: () {
        _animationController.reverse();
      },
      child: Container(
        margin: const EdgeInsets.all(10),
        padding: const EdgeInsets.all(10),
        width: 120.0,
        height: 120.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
              colors: [Color(0xFFD35DAE), Color(0xFFFFE2C7)],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter),
          border: Border.all(
            color: Colors.grey, // Customize the ring color as needed
            width: 1.0, // Customize the ring width as needed
          ),
        ),
        child: Center(
          child: Container(
            width: 100.0,
            height: 100.0,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(
                color: Colors.white, // Customize the ring color as needed
                width: 5.0, // Customize the ring width as needed
              ),
            ),
            child: Transform.scale(
              scale: _scaleAnimation.value,
              child: Container(
                width: 100.0,
                height: 100.0,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.grey[200],
                    border: Border.all(
                      color: const Color(0xFFBF2929).withOpacity(0.3),
                      width: 1,
                    )),
                child: Stack(
                  children: [
                    Align(
                      alignment: Alignment.topCenter,
                      child: Container(
                          margin: const EdgeInsets.only(right: 2),
                          width: 65,
                          height: 65,
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white.withOpacity(0.6))),
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Text(
                        widget.isRunning ? "stop".tr() : "start".tr(),
                        style: GoogleFonts.inter(
                          color: ThemeColors.contractionButtonColor,
                          fontSize: 25.0,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }
}
