import 'package:al_karam_freezables/core/colors_manager.dart';
import 'package:al_karam_freezables/features/main_layout/cubit/main_layout_cubit.dart';

import 'package:al_karam_freezables/features/main_layout/widgets/custom_bottom_nav_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainLayoutScreen extends StatelessWidget {
  const MainLayoutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = BlocProvider.of<MainLayoutCubit>(context);
    return BlocBuilder<MainLayoutCubit, MainlayoutState>(
      builder: (context, state) {
        return Scaffold(
          backgroundColor: ColorsManager.pureWhite,
          extendBody: true,
          bottomNavigationBar: CustomBottomNavBar(),
          body: cubit.tabs[cubit.currentTab],
        );
      },
    );
  }
}
