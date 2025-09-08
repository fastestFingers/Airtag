import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/consts/textStyles_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CloudTitleWidget extends StatelessWidget {
  final String title;

  const CloudTitleWidget({
    super.key,
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final sizes = screenWidth <= 360
        ? ResponsiveSizes.smallPhone
        : ResponsiveSizes.bigPhone;

    final headingStyles = screenWidth <= 360
        ? AppTextStyles.smallPhoneLarge.copyWith(
            fontSize: AppTextStyles.smallPhoneLarge.fontSize!,
            color: Theme.of(context).primaryColor,
          )
        : AppTextStyles.bigPhoneLarge.copyWith(
            fontSize: AppTextStyles.bigPhoneLarge.fontSize!,
            color: Theme.of(context).primaryColor,
          );

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 70.w, vertical: 10.h),
      child: SizedBox(
        height: 90.h, 
        // reduced height compared to SettingsOptionsWidgets
        child: Stack(
          children: [
            /// Background cloud image
            Positioned.fill(
              child: SvgPicture.asset(
                ImageConstants.settingLayer, // same background cloud as before
                fit: BoxFit.fill,
              ),
            ),

            /// Centered title
            Center(
              child: Text(
                title,
                style: headingStyles,
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
