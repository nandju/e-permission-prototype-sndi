import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'dart:async';

class DelayedAnimation extends StatefulWidget {
  final Widget child;
  final int animationDelay; // Changé de 'delay' à 'animationDelay'
  const DelayedAnimation({super.key, required this.animationDelay, required this.child}); // Changé le paramètre

  @override
  _DelayedAnimationState createState() => _DelayedAnimationState();
}

class _DelayedAnimationState extends State<DelayedAnimation> 
with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _animOffset;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: Duration(milliseconds: 800),  
    );

    final curve = CurvedAnimation(
      parent: _controller, 
      curve: Curves.decelerate,
    );

    _animOffset = Tween(
      begin: Offset(0.0, -0.35),
      end: Offset.zero,
    ).animate(curve);

    Timer(Duration(milliseconds: widget.animationDelay), () { // Changé de 'widget.delay' à 'widget.animationDelay'
      _controller.forward();
    });
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _controller,
      child: SlideTransition(
        position: _animOffset,
        child: widget.child,
      ),
    );
  }
}