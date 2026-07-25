import 'dart:async';

import 'package:athah_growth/features/core/controller/onBoardingController.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

class OtpScreen extends StatefulWidget {




  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {

  int secondsRemaining = 30;
  Timer? timer;
   String mobileNumber="9999999999";
  Map<String, dynamic> args = {};
  OnBoardingController controller=Get.put(OnBoardingController());

  @override
  void initState() {
    super.initState();
    startTimer();

    args = Get.arguments ?? {};
    mobileNumber=args["mobile"];


    ever(controller.resetCounter, (reset) {
      if (reset) {
        setState(() {
          secondsRemaining = 30;
        });
        startTimer(); // Restart the countdown
        controller.resetCounter.value = false; // Reset the flag
      }
    });

  }

  void startTimer() {
    timer?.cancel();

    secondsRemaining = 30;

    timer = Timer.periodic(
      const Duration(seconds: 1),
          (timer) {
        if (secondsRemaining == 0) {
          timer.cancel();
        } else {
          setState(() {
            secondsRemaining--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {

    final defaultPinTheme = PinTheme(
      width: 55,
      height: 60,

      textStyle: const TextStyle(
        fontSize: 22,
        fontWeight: FontWeight.bold,
        color: Colors.white,
      ),

      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFD4AF37),
          width: 1.5,
        ),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: SizedBox(
            height: MediaQuery.of(context).size.height * .85,

            child: Column(
              children: [

                const SizedBox(height: 40),

                Container(
                  height: 100,
                  width: 100,

                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFFD4AF37)
                        .withOpacity(.15),
                  ),

                  child: const Icon(
                    Icons.lock_outline_rounded,
                    size: 50,
                    color: Color(0xFFD4AF37),
                  ),
                ),

                const SizedBox(height: 30),

                Text(
                  "verify_otp".tr,
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                const SizedBox(height: 10),

                Text(
                  "enter_six_digit_code".tr,
                  textAlign: TextAlign.center,
                  style: GoogleFonts.poppins(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 6),

                Text(
                  mobileNumber,
                  style: GoogleFonts.poppins(
                    color: const Color(0xFFD4AF37),
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),

                const SizedBox(height: 40),

                Pinput(
                  length: 6,
                  controller: controller.otpController,
                  defaultPinTheme: defaultPinTheme,

                  focusedPinTheme: defaultPinTheme.copyDecorationWith(
                    border: Border.all(
                      color: const Color(0xFFF7D774),
                      width: 2,
                    ),
                  ),

                  submittedPinTheme: defaultPinTheme,

                  onCompleted: (pin) {
                    debugPrint(pin);
                  },
                ),

                const SizedBox(height: 40),

                SizedBox(
                  width: double.infinity,
                  height: 55,

                  child: ElevatedButton(
                    onPressed: () {
                      if(controller.otpController.text.length<6){
                        AppDialogs.showErrorDialog(context: context, message: "Please enter otp sent to your register mobile number !");
                      }else{
                        controller.verifyOtp(context, mobileNumber);
                      }

                      // Verify OTP API
                    },

                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xFFD4AF37),

                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(16),
                      ),
                    ),

                    child: Text(
                      "verify_otp".tr,
                      style: GoogleFonts.poppins(
                        color: Colors.black,
                        fontWeight: FontWeight.w700,
                        fontSize: 16,
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 30),

                if (secondsRemaining > 0)
                  Text(
                    "Resend OTP in 00:${secondsRemaining.toString().padLeft(2, '0')}",
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                if (secondsRemaining == 0)
                  TextButton(
                    onPressed: () {
                      controller.resendOtp(mobileNumber, context);
                      // Resend OTP API
                    },

                    child: Text(
                      "resend_verify".tr,
                      style: GoogleFonts.poppins(
                        color: const Color(0xFFD4AF37),
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),

                const Spacer(),

                TextButton.icon(
                  onPressed: () {
                    Navigator.pop(context);
                  },

                  icon: const Icon(
                    Icons.edit,
                    color: Color(0xFFD4AF37),
                    size: 18,
                  ),

                  label: Text(
                    "change_mobile_number".tr,
                    style: GoogleFonts.poppins(
                      color: const Color(0xFFD4AF37),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}