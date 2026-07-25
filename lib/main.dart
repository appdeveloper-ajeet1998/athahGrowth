import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/notoficationService.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get/get.dart';
import 'package:firebase_core/firebase_core.dart';

import 'features/core/languageController.dart';
import 'features/splash.dart';
import 'firebase_options.dart';
import 'localization/app_transalation.dart';


Future<void> main() async {

  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await Get.putAsync<NotificationService>(
        () async => await NotificationService().init(),
  );

  Get.put(LanguageController());

  runApp(const MyApp());

}

class MyApp extends StatelessWidget {

  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {

    final languageController =
    Get.find<LanguageController>();

    return Obx(() => GetMaterialApp(

      debugShowCheckedModeBanner: false,

      translations: AppTranslation(),

      locale: Locale(

        languageController.language.value,

        languageController.language.value == "en"
            ? "US"
            : "IN",

      ),

      fallbackLocale: const Locale("en", "US"),

      localizationsDelegates: const [

        GlobalMaterialLocalizations.delegate,

        GlobalWidgetsLocalizations.delegate,

        GlobalCupertinoLocalizations.delegate,

      ],

      supportedLocales: const [

        Locale("en", "US"),
        Locale("hi", "IN"),
        Locale("mr", "IN"),
        Locale("pa", "IN"),
        Locale("bn", "IN"),
        Locale("te", "IN"),
        Locale("ta", "IN"),
        Locale("gu", "IN"),
        Locale("ur", "IN"),
        Locale("kn", "IN"),
        Locale("or", "IN"),
        Locale("ml", "IN"),

      ],

      home: const SplashScreen(),

      getPages: AppRoutes.appRoutes(),

    ));
  }
}