import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/screens/layout/quran/models/sura_data.dart';
import 'package:islami/screens/layout/quran/surah_details.dart';

import '../constant/app_assets.dart';

class HistoryWidget extends StatelessWidget {
SuraData suraData;
   HistoryWidget({super.key,required this.suraData});

  @override
  Widget build(BuildContext context) {
    var theme =Theme.of(context);
    return
      InkWell(
        onTap: (){
          Navigator.pushNamed(context, SurahDetails.routName,
          arguments: suraData);
        },
        child: Container(
          margin: EdgeInsets.all(4),
          decoration: BoxDecoration(
              color:theme.primaryColor,
              borderRadius: BorderRadius.circular(20)
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                  padding: EdgeInsets.all(8),
                  child:
                  Expanded(child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(suraData.nameEn,style: theme.textTheme.bodyLarge!.copyWith(
                            color: theme.primaryColorDark),
                        ),
                        Text(suraData.nameAr,style: theme.textTheme.bodyLarge!.copyWith(
                            color: theme.primaryColorDark),
                        ),
                        Text("${suraData.ayaVerses}verses",style: theme.textTheme.bodySmall!.copyWith(
                            color: theme.primaryColorDark),
                        ),
                      ]))),

              Image.asset(AppAssets.suraHistory,height: 130,)

            ],
          ),

        ),
      );
  }
}
