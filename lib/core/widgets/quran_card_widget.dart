import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:islami/screens/layout/quran/quran_screen.dart';
import 'package:islami/screens/layout/quran/surah_details.dart';

import '../../screens/layout/quran/models/sura_data.dart';
import '../constant/app_assets.dart';

class QuranCardWidget extends StatelessWidget {
  SuraData suraData;
  void Function(int) ontap;

   QuranCardWidget({super.key,
     required this.suraData,
     required this.ontap});

  @override
  Widget build(BuildContext context) {
    var theme=Theme.of(context);
    return
      InkWell(
        onTap: (){
          ontap(suraData.index);
          Navigator.pushNamed(context, SurahDetails.routName, arguments: suraData);
        },
         child:  Row(
            children: [

              Container(
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(AppAssets.surahIcon),
                    fit: BoxFit.cover,
                  ),
                ),
                child: Text(
                  "${suraData.index + 1}",
                  style: theme.textTheme.bodyLarge
                ),
              ),

              const SizedBox(width: 20),

              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    suraData.nameEn,
                    style: theme.textTheme.bodyMedium
                  ),
                  Text(
                    "${suraData.ayaVerses} verses",
                    style:theme.textTheme.bodySmall
                  ),
                ],
              ),

              const Spacer(),

              Text(
                suraData.nameAr ,
                style: const TextStyle(
                  fontSize: 22,
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          )
      );
  }
}


