import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:news_app/features/home/screens/cubit/home_cubit.dart';
import 'package:news_app/features/home/screens/home_repo.dart';
import 'features/home_layout/home_layout_cubit.dart';
import 'features/home_layout/sereens/home_layout_screens.dart';
import 'features/search/cubit/search_cubit.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translation',
      fallbackLocale: Locale('ar'),
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(create: (context) => HomeLayoutCubit()),
            BlocProvider(create:(context)=>HomeCubit(homeRepo: homerepoimpl()) ),
            BlocProvider(create:(context)=>SearchCubit(homeRepo: homerepoimpl()) )
          ],
          child: MaterialApp(
            localizationsDelegates: context.localizationDelegates,
            supportedLocales: context.supportedLocales,
            locale: context.locale,
            debugShowCheckedModeBanner: false,
            initialRoute: "/",
            routes: {
              "/": (_) => home_layout(),
            },

          ),
        );
      },
    );
  }
}

