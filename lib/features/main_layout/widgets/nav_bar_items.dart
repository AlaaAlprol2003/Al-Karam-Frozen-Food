import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/features/main_layout/cubit/main_layout_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

class NavBarItemWidget extends StatelessWidget {
  const NavBarItemWidget({
    super.key,
    required this.icon,
    required this.title,
    required this.index,
  });
  final IconData icon;
  final String title;
  final int index;
  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<MainLayoutCubit>(context);

    return Column(
      children: [
        Icon(
          icon,
          color: cubit.currentTab == index
              ? ColorsManager.deepFrostBlue
              : ColorsManager.textSecondary,
          size: cubit.currentTab == index ? 30.h : 25.h,
        ),
        SizedBox(height: 12.h),
        Text(
          title,
          style: GoogleFonts.roboto(
            fontSize: 14.sp,
            fontWeight:cubit.currentTab == index ? FontWeight.bold : FontWeight.w500,
            color:cubit.currentTab == index ?ColorsManager.deepFrostBlue
             : ColorsManager.textSecondary,
          ),
        ),
      ],
    );
  }
}

class NavBarItem {
  IconData icon;
  String title;
  int index;
  NavBarItem({required this.icon, required this.title, required this.index});

  static List<NavBarItem> items = [
    NavBarItem(icon: Icons.home, title: "الرئيسية", index: 0),
    NavBarItem(icon: Icons.category, title: "مفضلاتك", index: 1),
    NavBarItem(icon: Icons.shopping_cart, title: "طلباتك", index: 2),
    NavBarItem(icon: Icons.person, title: "حسابك", index: 3),
  ];
}
