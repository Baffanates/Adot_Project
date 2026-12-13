// Import necessary packages
import 'dart:math';
import 'package:adot_mobile/core/colors/colors.dart';
import 'package:flutter/material.dart';

// Define a StatefulWidget for the AnimatedDots widget
class AnimatedDots extends StatefulWidget {
  Color color;
  AnimatedDots({this.color = ThemeColors.primary, super.key});

  @override
  _AnimatedDotsState createState() => _AnimatedDotsState();
}

// Define the state class for the AnimatedDots widget
class _AnimatedDotsState extends State<AnimatedDots> {
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        _AnimatedDot(widget.color), // Display the first animated dot
        const SizedBox(width: 5), // Add spacing
        _AnimatedDot(widget.color), // Display the second animated dot
        const SizedBox(width: 5), // Add spacing
        _AnimatedDot(widget.color), // Display the third animated dot
      ],
    );
  }
}

// Define a StatefulWidget for an individual animated dot
class _AnimatedDot extends StatefulWidget {
  Color color;
  _AnimatedDot(this.color);
  @override
  _AnimatedDotState createState() => _AnimatedDotState();
}

// Define the state class for an individual animated dot
class _AnimatedDotState extends State<_AnimatedDot>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();

    // Initialize an AnimationController with random duration for each dot
    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 200 + Random().nextInt(500)),
    )..repeat(
        reverse: true); // Repeating animation in forward and reverse direction

    // Define an animation with scale transformation
    _animation = Tween<double>(begin: 1.0, end: 1.5).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose(); // Dispose of the animation controller
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
        scale: _animation, // Apply the scale animation
        child: Container(
          width: 10,
          height: 10,
          decoration: BoxDecoration(
            color: widget.color,
            shape: BoxShape.circle, // Set dot shape to circle
          ),
        ));
  }
}
