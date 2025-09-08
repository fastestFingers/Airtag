// ignore_for_file: library_private_types_in_public_api

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'dart:developer' as developer;

class CloudWidget extends StatefulWidget {
  final String assetPath;
  final double width;
  final double height;
  final bool fromLeft;
  final double padding;
  final String routeName;
  final int index;

  const CloudWidget({
    super.key,
    required this.assetPath,
    required this.width,
    required this.height,
    required this.fromLeft,
    required this.padding,
    required this.routeName,
    required this.index,
  });

  @override
  _CloudWidgetState createState() => _CloudWidgetState();
}

class _CloudWidgetState extends State<CloudWidget> with TickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _slideAnimation;
  late Animation<double> _opacityAnimation;

  @override
  void initState() {
    super.initState();
    developer.log('CloudWidget ${widget.index} initialized', name: 'CloudWidget');

    // Initialize animation controller (2 seconds duration)
    _controller = AnimationController(vsync: this, duration: const Duration(seconds: 2));

    // Define slide animation: from left (-100 to 0) or right (100 to 0)
    _slideAnimation = Tween<double>(
      begin: widget.fromLeft ? -100 : 100,
      end: 0,
    ).animate(_controller)
      ..addListener(() => setState(() {}))
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          developer.log('Cloud ${widget.index} animation completed', name: 'CloudWidget');
        }
      });

    // Define opacity animation: fade in from 0 to 1
    _opacityAnimation = Tween<double>(begin: 0, end: 1).animate(_controller)
      ..addListener(() => setState(() {}));

    // Start animation with delay based on index (2 seconds per cloud)
    Future.delayed(Duration(seconds: widget.index * 1), () => _controller.forward());
  }

  @override
  void dispose() {
    developer.log('CloudWidget ${widget.index} disposed', name: 'CloudWidget');
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        developer.log('Cloud ${widget.index} tapped, navigating to ${widget.routeName}', name: 'CloudWidget');
        Navigator.pushNamed(context, widget.routeName);
      },
      child: Opacity(
        opacity: _opacityAnimation.value,
        child: Transform.translate(
          offset: Offset(_slideAnimation.value.w, 0),
          child: Padding(
            padding: EdgeInsets.only(
              left: widget.fromLeft ? widget.padding : 0,
              right: !widget.fromLeft ? widget.padding : 0,
            ),
            child: SvgPicture.asset(
              widget.assetPath,
              width: widget.width,
              height: widget.height,
            ),
          ),
        ),
      ),
    );
  }
}