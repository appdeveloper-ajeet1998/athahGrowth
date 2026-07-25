import 'dart:io';

import 'package:athah_growth/utils/route_name.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/material.dart';
import 'package:fluttertoast/fluttertoast.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:intl/intl.dart';
import 'package:photo_view/photo_view.dart';
import 'package:share_plus/share_plus.dart';

import 'package:url_launcher/url_launcher.dart';

import '../features/dashboard_screen/appColors.dart';
import 'mypreferences.dart';


class Utils {
  static showToast(String message) {
    Fluttertoast.showToast(
        msg: message,
        textColor: Colors.black,
        backgroundColor: Colors.white,
        gravity: ToastGravity.CENTER,
        toastLength: Toast.LENGTH_SHORT);
  }

  static showSnackBar(String title, String message) {
    Get.snackbar(title, message);
  }

  static String formatSalaryLPA(num salary) {
    return (salary / 100000).toStringAsFixed(
      (salary % 100000 == 0) ? 0 : 1,
    );
  }

  static void showErrorPopup(
      BuildContext context,
      String message,
      ) {

    showDialog(

      context: context,

      builder: (_) {

        return Dialog(

          backgroundColor: Colors.transparent,

          child: Container(

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              color: const Color(0xff1E1F25),

              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: Colors.red,
              ),

            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const CircleAvatar(

                  radius: 35,

                  backgroundColor: Colors.red,

                  child: Icon(

                    Icons.close,

                    color: Colors.white,

                    size: 38,

                  ),

                ),

                const SizedBox(height: 20),

                const Text(

                  "Oops!",

                  style: TextStyle(

                    color: Colors.red,

                    fontWeight: FontWeight.bold,

                    fontSize: 22,

                  ),

                ),

                const SizedBox(height: 15),

                Text(

                  message,

                  textAlign: TextAlign.center,

                  style: const TextStyle(

                    color: Colors.white70,

                  ),

                ),

                const SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.red,

                      shape: RoundedRectangleBorder(

                        borderRadius: BorderRadius.circular(15),

                      ),

                    ),

                    onPressed: () {

                      Get.back();

                    },

                    child: const Text(

                      "OK",

                      style: TextStyle(

                        color: Colors.white,

                      ),

                    ),

                  ),

                )

              ],

            ),

          ),

        );

      },

    );

  }
  static void showSuccessPopup(
      BuildContext context,
      String message,
      ) {

    showDialog(

      context: context,

      builder: (_) {

        return Dialog(

          backgroundColor: Colors.transparent,

          child: Container(

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              color: const Color(0xff1E1F25),

              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: const Color(0xffD4AF37),
              ),

            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const CircleAvatar(

                  radius: 35,

                  backgroundColor: Color(0xffD4AF37),

                  child: Icon(

                    Icons.check,

                    size: 38,

                    color: Colors.black,

                  ),

                ),

                const SizedBox(height: 20),

                const Text(

                  "Success",

                  style: TextStyle(

                    color: Color(0xffD4AF37),

                    fontSize: 22,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height: 15),

                Text(

                  message,

                  textAlign: TextAlign.center,

                  style: const TextStyle(

                    color: Colors.white70,

                    fontSize: 15,

                  ),

                ),

                const SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: const Color(0xffD4AF37),

                      shape: RoundedRectangleBorder(

                        borderRadius: BorderRadius.circular(15),

                      ),

                    ),

                    onPressed: () {

                      Get.back();

                    },

                    child: const Text(

                      "OK",

                      style: TextStyle(

                        color: Colors.black,

                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  ),

                )

              ],

            ),

          ),

        );

      },

    );

  }

  // ✅ Show popup and navigate back to the previous screen
  static void showPopupAndGoBack(
      BuildContext context,
      String message,
      String route,
      ) {

    showDialog(

      context: context,

      barrierDismissible: false,

      builder: (_) {

        return Dialog(

          backgroundColor: Colors.transparent,

          child: Container(

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              color: const Color(0xff1E1F25),

              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: const Color(0xffD4AF37),
              ),

            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const CircleAvatar(

                  radius: 35,

                  backgroundColor: Color(0xffD4AF37),

                  child: Icon(

                    Icons.check,

                    color: Colors.black,

                    size: 38,

                  ),

                ),

                const SizedBox(height: 20),

                const Text(

                  "Success",

                  style: TextStyle(

                    color: Color(0xffD4AF37),

                    fontSize: 22,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height: 15),

                Text(

                  message,

                  textAlign: TextAlign.center,

                  style: const TextStyle(

                    color: Colors.white70,

                  ),

                ),

                const SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: const Color(0xffD4AF37),

                      shape: RoundedRectangleBorder(

                        borderRadius: BorderRadius.circular(15),

                      ),

                    ),

                    onPressed: () {

                      Get.back();

                      Get.offAllNamed(route);

                    },

                    child: const Text(

                      "Continue",

                      style: TextStyle(

                        color: Colors.black,

                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  ),

                )

              ],

            ),

          ),

        );

      },

    );

  }

  static void showErrorPopupAndGoBack(
      BuildContext context,
      String message,
      String route,
      ) {

    showDialog(

      context: context,

      barrierDismissible: false,

      builder: (_) {

        return Dialog(

          backgroundColor: Colors.transparent,

          child: Container(

            padding: const EdgeInsets.all(22),

            decoration: BoxDecoration(

              color: const Color(0xff1E1F25),

              borderRadius: BorderRadius.circular(24),

              border: Border.all(
                color: Colors.red,
              ),

            ),

            child: Column(

              mainAxisSize: MainAxisSize.min,

              children: [

                const CircleAvatar(

                  radius: 35,

                  backgroundColor: Colors.red,

                  child: Icon(

                    Icons.close,

                    color: Colors.white,

                    size: 38,

                  ),

                ),

                const SizedBox(height: 20),

                const Text(

                  "Oops!",

                  style: TextStyle(

                    color: Colors.red,

                    fontSize: 22,

                    fontWeight: FontWeight.bold,

                  ),

                ),

                const SizedBox(height: 15),

                Text(

                  message,

                  textAlign: TextAlign.center,

                  style: const TextStyle(

                    color: Colors.white70,

                  ),

                ),

                const SizedBox(height: 25),

                SizedBox(

                  width: double.infinity,

                  child: ElevatedButton(

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.red,

                      shape: RoundedRectangleBorder(

                        borderRadius: BorderRadius.circular(15),

                      ),

                    ),

                    onPressed: () {

                      Get.back();

                      Get.offNamed(route);

                    },

                    child: const Text(

                      "OK",

                      style: TextStyle(

                        color: Colors.white,

                        fontWeight: FontWeight.bold,

                      ),

                    ),

                  ),

                )

              ],

            ),

          ),

        );

      },

    );

  }

  static void showLoading({
    String message = "Please wait...",
  }) {
    Get.dialog(
      Center(
        child: Container(
          width: 260,
          padding: const EdgeInsets.all(24),

          decoration: BoxDecoration(
            color: const Color(0xff1E1F25),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xffD4AF37)
                  .withOpacity(.25),
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.4),
                blurRadius: 25,
                spreadRadius: 2,
              ),
            ],
          ),

          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              /// GOLD LOADER
              SizedBox(
                height: 70,
                width: 70,
                child: CircularProgressIndicator(
                  strokeWidth: 4,
                  valueColor:
                  AlwaysStoppedAnimation(
                    Color(0xffD4AF37),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                    decoration: TextDecoration.none
                ),
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
      barrierColor: Colors.black54,
    );
  }

  static void hideLoading() {
    if (Get.isDialogOpen ?? false) {
      Get.back();
    }
  }

  static void showLogoutPopup() {
    Get.dialog(
      Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 25),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: const Color(0xff1E1F25),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: const Color(0xffD4AF37),
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(.45),
                blurRadius: 20,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [

              Container(
                height: 75,
                width: 75,
                decoration: BoxDecoration(
                  color: const Color(0xffD4AF37).withOpacity(.15),
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: const Color(0xffD4AF37),
                  ),
                ),
                child: const Icon(
                  Icons.logout_rounded,
                  color: Color(0xffD4AF37),
                  size: 38,
                ),
              ),

              const SizedBox(height: 20),

               Text(
                "logout".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 12),

               Text(
                "are_you_sure_logout".tr,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white70,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 28),

              Row(
                children: [

                  Expanded(
                    child: OutlinedButton(
                      onPressed: () {
                        Get.back();
                      },
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size.fromHeight(52),
                        side: const BorderSide(
                          color: Color(0xffD4AF37),
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child:  Text(
                        "no".tr,
                        style: TextStyle(
                          color: Color(0xffD4AF37),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(width: 15),

                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {

                        await MyPreferences.clearUserDetails();

                        Get.offAllNamed(RouteName.loginScreen);
                      },
                      style: ElevatedButton.styleFrom(
                        elevation: 0,
                        backgroundColor: const Color(0xffD4AF37),
                        foregroundColor: Colors.black,
                        minimumSize: const Size.fromHeight(52),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child:  Text(
                        "logout".tr,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
      barrierDismissible: false,
    );
  }

  static void launchURL(String url) async {
    final Uri uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw 'Could not launch $url';
    }
  }


  static Future<void> makeCall(String phoneNumber) async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phoneNumber.trim(),
    );

    if (await canLaunchUrl(phoneUri)) {
      await launchUrl(phoneUri);
    } else {
      Get.snackbar(
        "Error",
        "Unable to make phone call",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }


  static Future<void> openWhatsApp(String phone, {String message = ""}) async {
    // Remove spaces, +, -, etc.
    phone = phone.replaceAll(RegExp(r'[^0-9]'), '');

    // Ensure country code is present (India example)
    if (!phone.startsWith("91")) {
      phone = "91$phone";
    }

    final Uri uri = Uri.parse(
      "https://wa.me/$phone?text=${Uri.encodeComponent(message)}",
    );

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    } else {
      Get.snackbar(
        "Error",
        "WhatsApp is not installed",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  static void sendEmail(String email) async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      query: 'subject=Unicus Support&body=Hi,', // Optional subject & body
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      throw "Could not launch $emailUri";
    }
  }

  static void shareApp() {
    Share.share(
      "Check out this amazing app: https://play.google.com/store/apps/details?id=com.app.unicusloans \n\nFor iOS: https://apps.apple.com/app/id123456789",
      subject: "Amazing App!",
    );
  }
  static void shareOnWhatsApp() async {
    String message = "Check out this amazing app: https://play.google.com/store/apps/details?id=com.app.unicusloans \n\nFor iOS: https://apps.apple.com/app/id123456789";
    String url = "https://wa.me/?text=${Uri.encodeComponent(message)}";

    if (await canLaunchUrl(Uri.parse(url))) {
      await launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
    } else {
      throw "Could not launch WhatsApp";
    }
  }

  static String formatDate(String? date) {
    if (date == null || date.isEmpty) return "";

    return DateFormat("dd MMM yyyy")
        .format(DateTime.parse(date));
  }
 static Future<String?> getDeviceId() async {
    final DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();

    if (Platform.isAndroid) {
      AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
      return androidInfo.id; // Unique Android ID
    } else if (Platform.isIOS) {
      IosDeviceInfo iosInfo = await deviceInfo.iosInfo;
      return iosInfo.identifierForVendor; // Unique iOS ID
    }
    return null;
  }
  static String calculateAge(String dob) {
    // int age = calculateAge("1995-08-15");
    // print(age);

    DateTime birthDate = DateTime.parse(dob);
    DateTime today = DateTime.now();

    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month &&
            today.day < birthDate.day)) {
      age--;
    }

    return age.toString();
  }
  static int calculateAgeInt(String dob) {
    // int age = calculateAge("1995-08-15");
    // print(age);

    DateTime birthDate = DateTime.parse(dob);
    DateTime today = DateTime.now();

    int age = today.year - birthDate.year;

    if (today.month < birthDate.month ||
        (today.month == birthDate.month &&
            today.day < birthDate.day)) {
      age--;
    }

    return age;
  }

  static void showSuccess(String message) {
    Get.snackbar(
      "Success",
      message,
      backgroundColor: const Color(0xff1E1F25),
      colorText: Colors.white,
      borderColor: const Color(0xffD4AF37),
      borderWidth: 1,
      icon: const Icon(
        Icons.check_circle,
        color: Color(0xffD4AF37),
      ),
    );
  }

  static void showError(String message) {
    Get.snackbar(
      "Error",
      message,
      backgroundColor: const Color(0xff1E1F25),
      colorText: Colors.white,
      borderColor: Colors.red,
      borderWidth: 1,
      icon: const Icon(
        Icons.error,
        color: Colors.red,
      ),
    );
  }

 static void showImagePreview(BuildContext context, String imageUrl) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => Scaffold(
          backgroundColor: Colors.black,
          appBar: AppBar(
            backgroundColor: Colors.black,
          ),
          body: PhotoView(
            imageProvider: NetworkImage(imageUrl),
            minScale: PhotoViewComputedScale.contained,
            maxScale: PhotoViewComputedScale.covered * 3,
          ),
        ),
      ),
    );
  }

  static Future<void> openMeeting(String url) async {

    if (url.trim().isEmpty) return;

    String meetingUrl = url.trim();

    if (!meetingUrl.startsWith("http://") &&
        !meetingUrl.startsWith("https://")) {
      meetingUrl = "https://$meetingUrl";
    }

    final Uri uri = Uri.parse(meetingUrl);

    if (await canLaunchUrl(uri)) {

      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );

    } else {

      throw Exception("Unable to open meeting.");

    }
  }
}
