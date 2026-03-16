import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/screens/layout/quran/quran_screen.dart';

import 'package:islami/core/constant/app_assets.dart';
import '../../../core/theme/app_color.dart';
import '../../../core/widgets/quran_card_widget.dart';
import 'models/sura_data.dart';

class SurahDetails extends StatelessWidget {
  static const String routName="surahDetails";
  const SurahDetails({super.key});

  @override
  Widget build(BuildContext context) {
    var theme=Theme.of(context);
    var arg = ModalRoute.of(context)!.settings.arguments as SuraData;
    return Scaffold(
      backgroundColor: theme.primaryColorDark,
      appBar: AppBar(
        title: Text(
         arg.nameEn,
        ),
      ),
      body: Column(
        children: [
          Row(
            textDirection: TextDirection.ltr,
            children: [
              Image.asset(AppAssets.surahDetailsLeft),
              Spacer(),
              Text(
                arg.nameAr,style: theme.textTheme.bodyMedium!.copyWith(//عشان اغير اللون الي معمول ف ال theme
                color: AppColor.gold
              ),),
              Spacer(),
              Image.asset(AppAssets.surahDetailsRight),


            ],
          ),
          Spacer(),
          Image.asset(AppAssets.surahDown)

        ],
      ),
    );
  }
}
