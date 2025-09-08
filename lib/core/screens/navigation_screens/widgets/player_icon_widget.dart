import 'package:airtag/consts/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PlayerIconWidget extends StatelessWidget {
  final String? imagePath; // optional user image path (can be null for now)

  const PlayerIconWidget({
    super.key,
    this.imagePath,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 260.h,
      width: 240.w, // avatar container width
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none, // let cloud spill out
        children: [
          /// Cloud (much wider than avatar, spilling out)
          Positioned(
            bottom: 0, // align at bottom of stack
            child: SizedBox(
              height: 120.h,
              width: 250.w, // make cloud wider
              child: SvgPicture.asset(
                ImageConstants.settingLayer,
                fit: BoxFit.fill,
              ),
            ),
          ),

          /// Big user avatar (centered above cloud)
          Positioned(
            bottom: 15,
            child: Container(
              width: 180.w,
              height: 180.w,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.grey,
                border: Border.all(color: Colors.white, width: 2.w),
              ),
              child: ClipOval(
                child: imagePath != null
                    ? Image.asset(
                        imagePath!,
                        fit: BoxFit.cover,
                      )
                    : Icon(
                        Icons.person,
                        size: 80.sp,
                        color: Colors.white,
                      ),
              ),
            ),
          ),

          /// Edit icon (bottom-right of avatar)
          Positioned(
            bottom: 30.h,
            right: 40.w,
            child: Container(
              width: 40.w,
              height: 40.w,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black26,
                    blurRadius: 4,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              child: Icon(
                Icons.edit,
                size: 22.sp,
                color: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
