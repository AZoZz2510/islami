import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/constant/app_assets.dart';
import 'package:islami/core/theme/app_color.dart';
import 'package:islami/screens/layout/layout_screen.dart';

class SplashScreen extends StatefulWidget {
  static const String routName = "splash";

  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
 @override
  void initState() {
    Future.delayed(Duration(seconds:2),(){
      Navigator.pushReplacementNamed(context, LayoutScreen.routName);
   });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.black,
      body: Center(
        child: Column(
          children: [
            Spacer(),
            Image.asset(AppAssets.logo),
            Spacer(),
            Image.asset(AppAssets.routeLogo),
          ],
        ),
      ),
    );
  }
}