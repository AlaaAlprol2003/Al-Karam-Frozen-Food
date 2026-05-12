import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class CustomTextFormField extends StatelessWidget {
  const CustomTextFormField({
    super.key,
    required this.label,
    this.preIcon,
    this.postIcon,
    this.keyboardType = TextInputType.text
  });
  final String label;
  final Widget? preIcon;
  final Widget? postIcon;
  final TextInputType keyboardType;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 12.0),
      child: TextFormField(
        cursorColor: ColorsManager.richGold,
        keyboardType: keyboardType,
        decoration: InputDecoration(
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: ColorsManager.richGold),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: ColorsManager.richGold),
          ),
          focusedBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: ColorsManager.richGold),
          ),
          errorBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(16.r),
            borderSide: BorderSide(color: Colors.red),
          ),
          labelText: label,
          labelStyle: GoogleFonts.roboto(
            color: ColorsManager.white,
            fontWeight: FontWeight.w500,
            fontSize: 20.sp,
          ),
          prefixIcon: preIcon,
          suffixIcon: postIcon,
          prefixIconColor: ColorsManager.richGold,
          suffixIconColor: ColorsManager.richGold,
          
        ),
      ),
    );
  }
}
