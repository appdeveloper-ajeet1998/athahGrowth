import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../features/core/languageController.dart';


class LanguageSelectionScreen extends StatelessWidget {
  LanguageSelectionScreen({super.key});

  final LanguageController controller =
  Get.find<LanguageController>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        elevation: 0,
        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor: const Color(0xff121212),
        title: Text(
          "language".tr,
          style: const TextStyle(
            color: Color(0xffD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx(
            () => ListView(
          padding: const EdgeInsets.all(20),
          children: [

            languageTile(
              title: "English",
              subtitle: "English",
              code: "en",
              flag: "🇬🇧",
            ),

            languageTile(
              title: "हिन्दी",
              subtitle: "Hindi",
              code: "hi",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "मराठी",
              subtitle: "Marathi",
              code: "mr",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "ਪੰਜਾਬੀ",
              subtitle: "Punjabi",
              code: "pa",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "বাংলা",
              subtitle: "Bengali",
              code: "bn",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "తెలుగు",
              subtitle: "Telugu",
              code: "te",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "தமிழ்",
              subtitle: "Tamil",
              code: "ta",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "ગુજરાતી",
              subtitle: "Gujarati",
              code: "gu",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "اردو",
              subtitle: "Urdu",
              code: "ur",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "ಕನ್ನಡ",
              subtitle: "Kannada",
              code: "kn",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "ଓଡ଼ିଆ",
              subtitle: "Odia",
              code: "or",
              flag: "🇮🇳",
            ),

            languageTile(
              title: "മലയാളം",
              subtitle: "Malayalam",
              code: "ml",
              flag: "🇮🇳",
            ),

          ],
        ),
      ),
    );
  }

  Widget languageTile({

    required String title,
    required String subtitle,
    required String code,
    required String flag,

  }) {

    bool selected =
        controller.language.value == code;

    return GestureDetector(

      onTap: () {

        controller.changeLanguage(code);

      },

      child: AnimatedContainer(

        duration: const Duration(milliseconds: 250),

        margin: const EdgeInsets.only(bottom: 18),

        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(

          color: const Color(0xff1E1F25),

          borderRadius:
          BorderRadius.circular(18),

          border: Border.all(

            color: selected
                ? const Color(0xffD4AF37)
                : Colors.white10,

            width: selected ? 2 : 1,

          ),

        ),

        child: Row(

          children: [

            Text(
              flag,
              style: const TextStyle(
                fontSize: 30,
              ),
            ),

            const SizedBox(width: 18),

            Expanded(

              child: Column(

                crossAxisAlignment:
                CrossAxisAlignment.start,

                children: [

                  Text(
                    title,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 5),

                  Text(
                    subtitle,
                    style: const TextStyle(
                      color: Colors.white54,
                      fontSize: 14,
                    ),
                  ),

                ],
              ),
            ),

            AnimatedContainer(

              duration:
              const Duration(milliseconds: 250),

              height: 28,

              width: 28,

              decoration: BoxDecoration(

                shape: BoxShape.circle,

                color: selected
                    ? const Color(0xffD4AF37)
                    : Colors.transparent,

                border: Border.all(
                  color: const Color(0xffD4AF37),
                ),

              ),

              child: selected
                  ? const Icon(
                Icons.check,
                size: 18,
                color: Colors.black,
              )
                  : null,

            ),

          ],
        ),
      ),
    );
  }
}