// ignore_for_file: must_be_immutable

import 'package:easy_localization/easy_localization.dart';
import 'package:evently/cache.dart';
import 'package:evently/core/theme_provider.dart';
import 'package:evently/core/theming.dart';
import 'package:evently/firebase/firebase_options.dart';
import 'package:evently/screens/add_event/add_event.dart';
import 'package:evently/screens/get_started.dart';
import 'package:evently/screens/home_screen.dart';
import 'package:evently/screens/login/login.dart';
import 'package:evently/screens/onboarding.dart';
import 'package:evently/screens/sign_up/sign_up.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:provider/provider.dart';
import 'package:evently/firebase/user_provider.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await Cache.init();
  await EasyLocalization.ensureInitialized();
  runApp(
    EasyLocalization(
      supportedLocales: [Locale('en'), Locale('ar')],
      path: 'assets/translations',
      fallbackLocale: Locale('en'),
      startLocale: Locale('en'),
      child: MultiProvider(providers: [
        ChangeNotifierProvider(create:(context) => ThemeProvider(),),
        ChangeNotifierProvider(create:(context) => UserProvider(),)
      ], child: MyApp(),
      ),
    ),
  );
}

class MyApp extends StatelessWidget {
  MyApp({super.key});
  bool first = Cache.read("first") ?? true;

  @override
  Widget build(BuildContext context) {
    var provider = Provider.of<ThemeProvider>(context);
    var userProvider=Provider.of<UserProvider>(context);
    return ScreenUtilInit(
      designSize: const Size(394, 840),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) => MaterialApp(
        theme: Theming.lightTheme(),
        darkTheme: Theming.darkTheme(),
        themeMode: provider.themeMode,
        localizationsDelegates: context.localizationDelegates,
        supportedLocales: context.supportedLocales,
        locale: context.locale,
        debugShowCheckedModeBanner: false,
        initialRoute: first ? GetStarted.routeName : userProvider.user==null? Login.routeName : Home.routeName,
        routes: {
          GetStarted.routeName: (context) => GetStarted(),
          Onboarding.routeName: (context) => Onboarding(),
          Home.routeName: (context) => Home(),
          Login.routeName: (context) => Login(),
          SignUp.routeName: (context) => SignUp(),
          AddEvent.routeName: (context) => AddEvent(),
        },
      ),
    );
  }
}
