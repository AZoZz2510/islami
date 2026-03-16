import 'package:flutter/material.dart';

import 'app_color.dart';

class AppTheme {
  static ThemeData darktheme= ThemeData(
      primaryColor: AppColor.gold,
      primaryColorDark: AppColor.black,
      primaryColorLight: AppColor.white,
      scaffoldBackgroundColor: AppColor.black,
      appBarTheme: AppBarTheme(
        titleTextStyle: TextStyle(
            color: AppColor.gold,
            fontWeight: FontWeight.bold,
            fontSize: 24

        ),
        backgroundColor: Colors.transparent,
        centerTitle: true,
        iconTheme: IconThemeData(color: AppColor.gold),
      ),
      textTheme: TextTheme(
      bodyLarge: TextStyle(
        fontWeight: FontWeight.bold,
        fontSize: 24,
        color: AppColor.white
      ),
        bodyMedium:  TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 20,
            color: AppColor.white
        ),
        bodySmall:  TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 16,
            color: AppColor.white
        )


      ),
  );
}