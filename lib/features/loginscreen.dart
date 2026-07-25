import 'dart:async';

import 'package:athah_growth/features/core/controller/onBoardingController.dart';
import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pinput/pinput.dart';

import '../utils/app_dialogs.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {

  final mobileController = TextEditingController();
  OnBoardingController controller=Get.put(OnBoardingController());



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Column(
                children: [

                  const SizedBox(height: 40),

                  Image.asset(
                    "images/logo.png",
                    height: 140,
                  ),

                  const SizedBox(height: 25),

                  Text(
                    "welcome_back".tr,
                    style: GoogleFonts.poppins(
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    "login_securely_with_your_mobil".tr,
                    textAlign: TextAlign.center,
                    style: GoogleFonts.poppins(
                      color: Colors.white70,
                    ),
                  ),

                  const SizedBox(height: 50),

                  TextField(
                    controller: controller.mobileController,
                    keyboardType: TextInputType.phone,
                    maxLength: 10,

                    style: const TextStyle(
                      color: Colors.white,
                    ),

                    decoration: InputDecoration(
                      prefixIcon: const Icon(
                        Icons.phone_android,
                        color: Color(0xFFD4AF37),
                      ),

                      hintText: "enter_mobile_number".tr,

                      hintStyle: const TextStyle(
                        color: Colors.white54,
                      ),

                      filled: true,
                      fillColor: const Color(0xFF1E1E1E),

                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 30),

                  SizedBox(
                    width: double.infinity,
                    height: 56,

                    child: ElevatedButton(
                      onPressed: () {
                        if(controller.mobileController.length<10 || controller.mobileController.toString().isEmpty){
                          AppDialogs.showErrorDialog(
                            context: context,
                            message: "Enter 10 digit valid mobile number !",
                          );
                        }else{
                          controller.login();
                        }

                      },

                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFD4AF37),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),

                      child: Text(
                        "get_otp".tr,
                        style: GoogleFonts.poppins(
                          color: Colors.black,
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 12,),
                 /* RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: Colors.white60,
                        fontSize: 14,
                      ),
                      children: const [
                        TextSpan(
                          text:
                          "You can do ",
                        ),
                        TextSpan(
                          text: "Google",
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                          ),
                        ),
                        TextSpan(
                          text: " login here !",
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 6,),*/
                  GestureDetector(
                    onTap: (){
                       Get.toNamed(RouteName.salesManagerSignupScreen);
                    },
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: TextSpan(
                        style: GoogleFonts.poppins(
                          color: Colors.white60,
                          fontSize: 14,
                        ),
                        children:  [
                          TextSpan(
                            text:
                            "continue_as_a".tr,
                          ),
                          TextSpan(
                            text: "Sales Manager",
                            style: TextStyle(
                              color: Color(0xFFD4AF37),
                              fontWeight: FontWeight.bold
                            ),
                          ),
                          TextSpan(
                            text: "here".tr,
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

                  Text(
                    "secure_login_via_otp".tr,
                    style: GoogleFonts.poppins(
                      color: Colors.white60,
                    ),
                  ),

                  const SizedBox(height: 10),

                  RichText(
                    textAlign: TextAlign.center,
                    text: TextSpan(
                      style: GoogleFonts.poppins(
                        color: Colors.white60,
                        fontSize: 12,
                      ),
                      children:  [
                        TextSpan(
                          text:
                          "by_agreeing".tr,
                        ),
                        TextSpan(
                          text: "terms".tr,
                          style: TextStyle(
                            color: Color(0xFFD4AF37),
                          ),
                        ),
                        TextSpan(
                          text: "privacy".tr,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}