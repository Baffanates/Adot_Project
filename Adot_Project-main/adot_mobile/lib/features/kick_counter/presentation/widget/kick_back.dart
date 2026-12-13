import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class KickBackWidget extends StatefulWidget {
  const KickBackWidget({super.key, required this.decrement});
  final VoidCallback decrement;

  @override
  State<KickBackWidget> createState() => _MyWidgetState();
}

class _MyWidgetState extends State<KickBackWidget>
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
        widget.decrement();
        _animationController.reverse();
      },
      onTapCancel: () {
        _animationController.reverse();
      },
      child: Center(
        child: Container(
          width: 40.0,
          height: 40.0,
          decoration: BoxDecoration(
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 2.0,
                offset: const Offset(0, 1),
              ),
            ],
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white, // Customize the ring color as needed
              width: 5.0, // Customize the ring width as needed
            ),
          ),
          child: Transform.scale(
            scale: _scaleAnimation.value,
            child: Container(
              width: 40.0,
              height: 40.0,
              decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Colors.grey[200],
                  border: Border.all(
                    color: const Color(0xFFBF2929).withOpacity(0.3),
                    width: 1,
                  )),
              child: Center(
                child: Image.asset(AppImages.kickBack),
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
