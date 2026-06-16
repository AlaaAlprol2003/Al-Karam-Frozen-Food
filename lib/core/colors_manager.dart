import 'package:flutter/material.dart';

class ColorsManager {
  static const Color deepBurgundy = Color(0XFF5F0020);
  static const Color richGold = Color(0xFFC0A060);
  static const Color white = Color(0xFFFFFFFF);
  static const Color primary = Color(0xFF003366);
  static const Color iceSurface = Color(
    0xFFF9F9FF,
  ); // الخلفية الأساسية للشاشات (Arctic White)
  static const Color pureWhite = Color(
    0xFFFFFFFF,
  ); // خلفية كروت المنتجات والـ Navigation Bar
  static const Color iceContainerLow = Color(
    0xFFF0F3FF,
  ); // خلفية خفيفة جداً للـ Chips أو الحاويات الفرعية

  // 2. الألوان السيادية والخطوط (Brand Identity)
  static const Color deepFrostBlue = Color(
    0xFF00448c,
  ); // اللون الأساسي: لاسم الشركة، العناوين الرئيسية، والأيقونات النشطة
  static const Color darkWine = Color(
    0xFF5F0020,
  ); // النبيتي الفخم: تستخدمه في لمسات معينة مثل الـ NavBar أو الهيدر لو حابب تبرز عراقة البراند

  // 3. ألوان التفاعل والأسعار والـ CTAs (Action Colors)
  static const Color sunsetOrange = Color(
    0xFFA63B00,
  ); // اللون الثانوي: للأسعار، لزرار الـ (+) إضافة للسلة، وللتنبيهات الحصرية
  // الذهبي الغني: متناسق جداً كأيقونات فوق الخلفيات النبيتي أو الأزرق الداكن

  // 4. النصوص والظلال والمعادلات الفرعية (Texts & Borders)
  static const Color textMain = Color(
    0xFF111C2D,
  ); // لون النصوص الأساسية (أسماء المنتجات) - مريح جداً للعين
  static const Color textSecondary = Color(
    0xFF424752,
  ); // لون النصوص الفرعية (مثل الأوزان: 500 جرام، أو الوصف)
  static const Color iceOutline = Color(0xFFC2C6D4);
}
