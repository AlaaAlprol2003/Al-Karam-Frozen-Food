import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/features/main_layout/cubit/main_layout_cubit.dart';
import 'package:al_karam_freezables/features/main_layout/widgets/nav_bar_items.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomBottomNavBar extends StatelessWidget {
  const CustomBottomNavBar({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<MainLayoutCubit>(context);
    return Container(
      width: double.infinity,
      height: 90.h,
      margin: REdgeInsets.symmetric(horizontal: 12, vertical: 12),
      padding: REdgeInsets.symmetric(vertical: 12),
      decoration: BoxDecoration(
        color: ColorsManager.iceContainerLow,
        borderRadius: BorderRadius.circular(24.r),
        boxShadow: [
          BoxShadow(
            color: ColorsManager.textMain.withValues(alpha:  0.06),
            spreadRadius: 0,
            blurRadius: 16,
            offset: const Offset(0, 4),
          ),
        ],
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,

        children: [
          ...List.generate(
            4,
            (index) => Expanded(
              child: InkWell(
                onTap: () {
                  cubit.changeTab(selectedtab: index);
                },
                child: NavBarItemWidget(
                  icon: NavBarItem.items[index].icon,
                  title: NavBarItem.items[index].title,
                  index: index,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
