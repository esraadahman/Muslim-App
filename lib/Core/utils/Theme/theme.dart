import 'package:flutter/material.dart';
import 'package:muslim_app/Core/constants/colors.dart';

ThemeData appTheme = ThemeData(
  scaffoldBackgroundColor: AppColors.background,
  appBarTheme: const AppBarTheme(
    backgroundColor: AppColors.background,
    elevation: 0,
    foregroundColor: AppColors.deepColor,
    centerTitle: true,
    iconTheme: IconThemeData(
      color: AppColors.deepColor,
    ),
  ),
  // elevatedButtonTheme: ElevatedButtonThemeData(
  //   style: ElevatedButton.styleFrom(
  //     backgroundColor: AppColors.secondary,
  //     foregroundColor: Colors.white,
  //     shape: RoundedRectangleBorder(
  //       borderRadius: BorderRadius.circular(30),
  //     ),
  //     padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
  //     textStyle: TextStyle(
  //       fontSize: 18,
  //            fontWeight: FontWeight.bold,
  //     ),
  //   ),
  // )
);
