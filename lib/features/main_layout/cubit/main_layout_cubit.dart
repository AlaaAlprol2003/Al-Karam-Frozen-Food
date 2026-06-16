import 'package:al_karam_freezables/features/main_layout/tabs/cart_tab.dart';
import 'package:al_karam_freezables/features/main_layout/tabs/categories_tab.dart';
import 'package:al_karam_freezables/features/main_layout/tabs/home_tab.dart';
import 'package:al_karam_freezables/features/main_layout/tabs/profile_tab.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainLayoutCubit extends Cubit<MainlayoutState> {
  MainLayoutCubit() : super(MainlayoutStateInitial());
  List<Widget> tabs = [HomeTab(), CategoriesTab(), CartTab(), ProfileTab()];
  int currentTab = 0;

  void changeTab({required int selectedtab}) {
    currentTab = selectedtab;
    emit(TabState());
  }
}

abstract class MainlayoutState {}

class MainlayoutStateInitial extends MainlayoutState {}

class TabState extends MainlayoutState {}
