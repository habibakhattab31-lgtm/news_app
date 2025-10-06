import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
class saved_scrren extends StatefulWidget {
  const saved_scrren({super.key});

  @override
  State<saved_scrren> createState() => _saved_scrrenState();
}

class _saved_scrrenState extends State<saved_scrren> {
  @override
  Widget build(BuildContext context) {
    final size =MediaQuery.sizeOf(context);
    return Scaffold(
      body: SafeArea(
        child: SizedBox(
          width: size.width,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TextButton(onPressed: (){
                if(context.locale.languageCode=='ar'){
                  context.setLocale(Locale('en'));
                }
                else{
                  context.setLocale(Locale('ar'));
                }
              }, child: Text(context.locale.languageCode,style: TextStyle(fontSize: 50),))
            ],

          ),
        ),
      ),
    );
  }
}
