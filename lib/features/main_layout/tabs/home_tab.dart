import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/core/models/category_model.dart';
import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';
import 'package:al_karam_freezables/features/main_layout/widgets/carousel_item.dart';
import 'package:al_karam_freezables/features/main_layout/widgets/category_item.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeTab extends StatelessWidget {
  const HomeTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 250.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: ColorsManager.iceContainerLow,
            borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(35.r),
              bottomRight: Radius.circular(35.r),
            ),
            boxShadow: [
              BoxShadow(
                color: ColorsManager.textMain.withValues(alpha: 0.06),
                spreadRadius: 0,
                blurRadius: 16,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Padding(
            padding: REdgeInsets.symmetric(vertical: 50, horizontal: 12),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "شركة الكرام",
                      style: GoogleFonts.cairo(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.deepFrostBlue,
                      ),
                    ),
                    Text(
                      "أهلاً بك، علاء 👋",
                      style: GoogleFonts.roboto(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.bold,
                        color: ColorsManager.textSecondary,
                      ),
                    ),
                  ],
                ),
                Spacer(),
                Padding(
                  padding: REdgeInsets.symmetric(horizontal: 16),
                  child: Container(
                    padding: REdgeInsets.symmetric(horizontal: 16, vertical: 4),
                    decoration: BoxDecoration(
                      color: ColorsManager.pureWhite,
                      borderRadius: BorderRadius.circular(16.r),
                      border: Border.all(
                        color: ColorsManager.iceOutline.withValues(alpha: 0.5),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: ColorsManager.textMain.withValues(alpha: 0.04),
                          blurRadius: 10,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "أبحث عن ما تريد...",
                        hintStyle: GoogleFonts.cairo(
                          color: ColorsManager.textSecondary.withValues(
                            alpha: 0.6,
                          ),
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        icon: Icon(
                          Icons.search,
                          color: ColorsManager.deepFrostBlue,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 24.h),
        CarouselSlider(
          items: List.generate(4, (index) => CarouselItem()),
          options: CarouselOptions(
            //enlargeFactor: 10 / 15,
            viewportFraction: 1,
            autoPlay: true,
          ),
        ),
        SizedBox(height: 16.h),
        Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: REdgeInsets.symmetric(horizontal: 16.0),
            child: Text(
              "الاقسام",
              style: GoogleFonts.cairo(
                fontSize: 24.sp,
                color: ColorsManager.deepFrostBlue,
              ),
            ),
          ),
        ),
        SizedBox(height: 16.h),
        SizedBox(
          height: 200.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            itemBuilder: (context, index) => CategoryItem(
              imageUrl: CategoryModel.categories[index].imageUrl,
              categoryName: CategoryModel.categories[index].name,
            ),
            separatorBuilder: (context, index) => SizedBox(width: 12.w),
            itemCount: CategoryModel.categories.length,
          ),
        ),
      ],
    );
  }
}
