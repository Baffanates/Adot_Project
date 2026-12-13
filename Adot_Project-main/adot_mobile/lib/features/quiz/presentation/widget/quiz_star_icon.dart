import 'package:adot_mobile/core/constants/app_images.dart';
import 'package:flutter/material.dart';

class QuizStarIcon extends StatefulWidget {
  int star;

  QuizStarIcon({required this.star});

  @override
  _QuizStarIconState createState() => _QuizStarIconState();
}

class _QuizStarIconState extends State<QuizStarIcon>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2), // Adjust the duration as needed
    );

    _animation = TweenSequence<double>([
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 1),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 1),
        weight: 1,
      ),
      TweenSequenceItem(
        tween: Tween<double>(begin: 0, end: 1),
        weight: 1,
      ),
    ]).animate(_controller);

    _controller.forward();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Opacity(
          opacity: _animation.value,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Image.asset(
                  widget.star > 0
                      ? AppImages.quiz_star_bright
                      : AppImages.quiz_star_dark,
                  width: 64,
                  height: 64),
              Column(
                children: [
                  Image.asset(widget.star > 1
                      ? AppImages.quiz_star_bright
                      : AppImages.quiz_star_dark,
                      width: 96, height: 96),
                  const SizedBox(
                    height: 16,
                  ),
                ],
              ),
              Image.asset(widget.star > 2
                      ? AppImages.quiz_star_bright
                      : AppImages.quiz_star_dark, width: 64, height: 64),
            ],
          ),
        );
      },
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}
