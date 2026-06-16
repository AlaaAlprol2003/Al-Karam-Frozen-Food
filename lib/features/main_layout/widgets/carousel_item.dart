import 'package:al_karam_freezables/core/routes_manager/assets_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CarouselItem extends StatelessWidget {
  const CarouselItem({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: REdgeInsets.symmetric(horizontal: 12.0),
      child: Image.asset(
        ImageAssets.bundle1,
        fit: BoxFit.cover,
        width: double.infinity,
      ),
    );
  }
}
