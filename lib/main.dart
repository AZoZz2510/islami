import 'package:flutter/material.dart';
import 'package:islami/core/theme/app_color.dart';
import 'package:islami/core/theme/app_theme.dart';
import 'package:islami/screens/layout/layout_screen.dart';
import 'package:islami/screens/layout/quran/surah_details.dart';
import 'package:islami/screens/splash_screen/splash_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      darkTheme: AppTheme.darktheme,
      themeMode: ThemeMode.dark  ,
      routes: {
        SplashScreen.routName:(context)=>SplashScreen(),
        LayoutScreen.routName:(context)=>LayoutScreen(),
        SurahDetails.routName:(context)=>SurahDetails()


      },
      initialRoute: SplashScreen.routName,
    );
  }
}
