import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CategoryItem extends StatelessWidget {
  const CategoryItem({
    super.key,
    required this.imageUrl,
    required this.categoryName,
  });
  final String imageUrl;
  final String categoryName;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(100.r),
          child: Image.asset(imageUrl,height: 100.h,)),
        SizedBox(height: 8.h),
        Text(
          categoryName,
          style: GoogleFonts.roboto(
            fontSize: 16.sp,
            color: ColorsManager.deepFrostBlue,
          ),
        ),
      ],
    );
  }
}
