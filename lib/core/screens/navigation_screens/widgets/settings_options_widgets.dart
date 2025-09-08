import 'package:airtag/consts/image_constants.dart';
import 'package:airtag/consts/responsive_constants.dart';
import 'package:airtag/consts/textStyles_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SettingsOptionsWidgets extends StatelessWidget {
  final int number;
  final String title;
  final String subtitle;
  final VoidCallback? onTap;

  const SettingsOptionsWidgets({
    super.key,
    required this.number,
    required this.title,
    required this.subtitle,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final sizes = screenWidth <= 360
        ? ResponsiveSizes.smallPhone
        : ResponsiveSizes.bigPhone;
    final textStyles = screenWidth <= 360
        ? AppTextStyles.smallPhoneRegular.copyWith(
            fontSize: AppTextStyles.smallPhoneRegular.fontSize!,
            color: Theme.of(context).primaryColor
          )
        : AppTextStyles.bigPhoneRegular.copyWith(
            fontSize: AppTextStyles.bigPhoneRegular.fontSize!,
            color: Theme.of(context).primaryColor
          );
    final headingStyles = screenWidth <= 360
        ? AppTextStyles.smallPhoneLarge.copyWith(
            fontSize: AppTextStyles.smallPhoneLarge.fontSize!,
            color: Theme.of(context).primaryColor
          )
        : AppTextStyles.bigPhoneLarge.copyWith(
            fontSize: AppTextStyles.bigPhoneLarge.fontSize! + 15,
            color: Theme.of(context).primaryColor
          );

    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: Container(
          height: 150.h,
          margin: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
          child: Stack(
            children: [
              /// Background layer
              Positioned.fill(
                child: SvgPicture.asset(
                  ImageConstants.settingLayer,
                  fit: BoxFit.fill,
                ),
              ),
              /// Content
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    /// Leading number
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10.0),
                      child: Container(
                        width: sizes['iconSize']['large'],
                        height: sizes['iconSize']['large'],
                        alignment: Alignment.center,
                       
                        child: Text(
                          number.toString(),
                          style: headingStyles.copyWith(color: Theme.of(context).primaryColor),
                        ),
                      ),
                    ),
                    //SizedBox(width: 15.w),
                    /// Title and Subtitle
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            title,
                            style: headingStyles,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 5.h),
                          Text(
                            subtitle,
                            style: textStyles,
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}