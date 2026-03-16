import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/core/constant/app_assets.dart';
import 'package:islami/core/theme/app_color.dart';
import 'package:islami/screens/layout/adan/adan_screen.dart';
import 'package:islami/screens/layout/hadith/hadith_screen.dart';
import 'package:islami/screens/layout/quran/quran_screen.dart';
import 'package:islami/screens/layout/radio/radio_screen.dart';
 import 'package:islami/screens/layout/tasbeh/tasbeh_screen.dart';

class LayoutScreen extends StatefulWidget {
  static const String routName = "layout";

  const LayoutScreen({super.key});

  @override
  State<LayoutScreen> createState() => _LayoutScreenState();
}

class _LayoutScreenState extends State<LayoutScreen> {
  int selectedIndex =0;
  List<Widget> screens=[
    QuranScreen(),
    HadithScreen(),
    TasbehScreen(),
    RadioScreen(),
    AdanScreen()
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      bottomNavigationBar: BottomNavigationBar(
        onTap: (value){
          selectedIndex=value;
          setState(() {});
        },
        currentIndex: selectedIndex,
        backgroundColor: AppColor.gold,
        //fixedColor: AppColor.white,
        type: BottomNavigationBarType.fixed,
        selectedIconTheme: IconThemeData(color: AppColor.white),
        selectedLabelStyle: TextStyle(color: AppColor.white),
        showSelectedLabels: false,
        items: [
          BottomNavigationBarItem(
            icon: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: selectedIndex!=0
                    ?Colors.transparent:
                    AppColor.black.withOpacity(0.5),
                borderRadius: BorderRadius.circular(14),
              ),
              child: ImageIcon(AssetImage(AppAssets.quranIcon)),
            ),
            label: "quran",
          ),
          BottomNavigationBarItem(
              icon:
              Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: selectedIndex!=1
                      ?Colors.transparent:
                  AppColor.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ImageIcon(AssetImage(AppAssets.hadithIcon)),
              ),
              label: "hadith"),
          BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: selectedIndex!=2
                      ?Colors.transparent:
                  AppColor.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: ImageIcon(AssetImage(AppAssets.tasbehIcon)),
              ),
              label: "tasbeh"),
          BottomNavigationBarItem(
              icon:
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                    decoration: BoxDecoration(
                      color: selectedIndex!=3
                          ?Colors.transparent:
                      AppColor.black.withOpacity(0.5),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child:ImageIcon(AssetImage(AppAssets.radioIcon)),
                  ),
              label: "radio"),
          BottomNavigationBarItem(
              icon: Container(
                padding: EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: selectedIndex!=4
                  ?Colors.transparent:
                  AppColor.black.withOpacity(0.5),
                  borderRadius: BorderRadius.circular(14),
                  ),
                child: ImageIcon(AssetImage(AppAssets.adanIcon)),
              ),
              label: "adan"),
        ],
      ),
      body: screens[selectedIndex],
    );
  }
}