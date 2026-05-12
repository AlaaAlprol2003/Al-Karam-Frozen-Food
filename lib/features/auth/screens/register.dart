import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/core/routes_manager/app_routes.dart';
import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';
import 'package:al_karam_freezables/core/widgets/custom_elevated_button.dart';
import 'package:al_karam_freezables/core/widgets/custom_text_button.dart';
import 'package:al_karam_freezables/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Register extends StatelessWidget {
  const Register({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      
      backgroundColor: Colors.transparent,
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(ImageAssets.background),
            fit: BoxFit.fill,
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding: REdgeInsets.symmetric(vertical: 12.0),
                  child: Image.asset(ImageAssets.logo, height: 200.h),
                ),
                CustomTextFormField(label: "الاسم", preIcon: Icon(Icons.person)),
                SizedBox(height: 12.h),
                CustomTextFormField(
                  label: "الايميل",
                  preIcon: Icon(Icons.email),
                  keyboardType: TextInputType.emailAddress,
                ),
                SizedBox(height: 12.h),
                CustomTextFormField(
                  label: "الرقم السرى",
                  preIcon: Icon(Icons.password),
                  keyboardType: TextInputType.visiblePassword,
                  postIcon: Icon(Icons.visibility_off),
                ),
                SizedBox(height: 12.h),
                CustomTextFormField(
                  label: "العنوان",
                  preIcon: Icon(Icons.location_on),
                  keyboardType: TextInputType.streetAddress,
                ),
                SizedBox(height: 12.h),
                CustomTextFormField(
                  label: "رقم التليفون",
                  preIcon: Icon(Icons.phone),
                  keyboardType: TextInputType.phone,
                ),
                SizedBox(height: 30.h),
                SizedBox(
                  width: double.infinity,
                  child: CustomElevatedButton(
                    text: "انشاء حساب",
                    onPressed: () {},
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextButton(onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.login);
                    }, text: "سجل الدخول"),
                    SizedBox(width: 12.h),
                    Text(
                      "هل لديك حساب بالفعل ؟",
                      textDirection: TextDirection.ltr,
            
                      style: GoogleFonts.roboto(
                        color: ColorsManager.white,
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
