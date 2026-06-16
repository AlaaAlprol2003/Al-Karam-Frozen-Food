import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/core/routes_manager/app_routes.dart';
import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';
import 'package:al_karam_freezables/core/widgets/custom_elevated_button.dart';
import 'package:al_karam_freezables/core/widgets/custom_text_button.dart';
import 'package:al_karam_freezables/core/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class Login extends StatelessWidget {
  const Login({super.key});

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
                  padding: REdgeInsets.symmetric(vertical: 40.0),
                  child: Image.asset(ImageAssets.logo, height: 250.h),
                ),

                CustomTextFormField(
                  label: "الاسم",
                  preIcon: Icon(Icons.person),
                ),
                SizedBox(height: 16.h),
                CustomTextFormField(
                  label: "الرقم السرى",
                  preIcon: Icon(Icons.password),
                  keyboardType: TextInputType.visiblePassword,
                  postIcon: Icon(Icons.visibility_off),
                ),
                SizedBox(height: 12.h),
                Align(
                  alignment: Alignment.centerRight,
                  child: CustomTextButton(
                    onPressed: () {},
                    text: "نسيت كلمة المرور",
                  ),
                ),
                SizedBox(height: 12.h),
                SizedBox(
                  width: double.infinity,
                  child: CustomElevatedButton(
                    text: "تسجيل الدخول",
                    onPressed: () {
                      Navigator.pushNamed(context, AppRoutes.mainLayout);
                    },
                  ),
                ),
                SizedBox(height: 12.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    CustomTextButton(
                      onPressed: () {
                        Navigator.pushNamed(context, AppRoutes.register);
                      },
                      text: "انشئ حساب",
                    ),
                    SizedBox(width: 12.h),
                    Text(
                      "ليس لديك حساب ؟",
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
