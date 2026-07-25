import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../utils/mypreferences.dart';


class LanguageController extends GetxController {

  RxString language = "en".obs;

  @override
  void onInit() {
    super.onInit();
    loadLanguage();
  }

  Future<void> loadLanguage() async {

    language.value =
        await MyPreferences.getLanguage() ?? "en";

    updateLocale(language.value);
  }

  Future<void> changeLanguage(String lang) async {

    language.value = lang;

    await MyPreferences.saveLanguage(lang);

    updateLocale(lang);
  }

  void updateLocale(String lang) {
    switch (lang) {
      case "en":
        Get.updateLocale(const Locale("en", "US"));
        break;

      case "hi":
        Get.updateLocale(const Locale("hi", "IN"));
        break;

      case "mr":
        Get.updateLocale(const Locale("mr", "IN"));
        break;

      case "pa":
        Get.updateLocale(const Locale("pa", "IN"));
        break;

      case "bn":
        Get.updateLocale(const Locale("bn", "IN"));
        break;

      case "te":
        Get.updateLocale(const Locale("te", "IN"));
        break;

      case "ta":
        Get.updateLocale(const Locale("ta", "IN"));
        break;

      case "gu":
        Get.updateLocale(const Locale("gu", "IN"));
        break;

      case "ur":
        Get.updateLocale(const Locale("ur", "IN"));
        break;

      case "kn":
        Get.updateLocale(const Locale("kn", "IN"));
        break;

      case "or":
        Get.updateLocale(const Locale("or", "IN"));
        break;

      case "ml":
        Get.updateLocale(const Locale("ml", "IN"));
        break;

      default:
        Get.updateLocale(const Locale("en", "US"));
    }
  }
}