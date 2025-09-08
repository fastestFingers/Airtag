import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';


class Tagalong extends StatelessWidget {
  const Tagalong({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final sizes = screenWidth <= 360
        ? ResponsiveSizes.smallPhone
        : ResponsiveSizes.bigPhone;

    return Scaffold(
      body: Stack(
        children: [
          /// Background
          Positioned.fill(
            child: SvgPicture.asset(
              ImageConstants.otherScreenBackground,
              fit: BoxFit.cover,
            ),
          ),

          /// Back button (top left)
          Positioned(
            top: 40.h,
            left: 20.w,
            child: GestureDetector(
              onTap: () => Navigator.pop(context),
              child: SvgPicture.asset(
                ImageConstants.backButton,
                width: sizes['iconSize']['large'],
              ),
            ),
          ),

          Positioned(
            top: 40.h,
            right: 20.w,
            child: SvgPicture.asset(
              ImageConstants.menuIcon, 
              width: sizes['iconSize']['regular'],
            ),
          ),

          
          Positioned(
            top: 60.h, 
            left: 20.w,
            right: 0,
            child: Center(
              child: SvgPicture.asset(
                ImageConstants.tagAlongLogo,
                width: sizes['cloudSize']['large'],
                height: sizes['cloudSize']['medium-small'],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
