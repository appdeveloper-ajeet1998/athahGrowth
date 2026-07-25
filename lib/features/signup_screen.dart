import 'package:athah_growth/features/core/controller/onBoardingController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../widgets/premium_text_field.dart';
import 'matrimonial/widgets/matrimonial_dropdown.dart';

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() =>
      _SignupScreenState();
}
Map<String, dynamic> args = {};
String mobile="";
OnBoardingController controller=Get.put(OnBoardingController());
String? selectedGender;


class _SignupScreenState
    extends State<SignupScreen> {



  @override
  void initState() {
    // TODO: implement initState
    // args = Get.arguments ?? {};
    // mobile=args["mobile"];
   // mobileController.text=mobile.toString();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      AppColors.background,

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 20),

              Center(
                child: Image.asset(
                  "images/logo.png",
                  height: 100,
                ),
              ),

              const SizedBox(height: 40),

               Text(
                "create_account".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 30,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

              const Text(
                "Join Athah Growth today",
                style: TextStyle(
                  color: Colors.white70,
                ),
              ),

              const SizedBox(height: 35),

              PremiumTextField(
                hint: "full_name".tr,
                icon: Icons.person,
                controller:
                controller.nameController,
              ),

              PremiumTextField(
                hint: "mobile_number".tr,
                icon: Icons.phone,
                controller:
                controller.mobileController,
                keyboardType:
                TextInputType.phone,
              ),

              PremiumTextField(
                hint: "email_address".tr,
                icon: Icons.email,
                controller:
                controller.emailController,
                keyboardType:
                TextInputType.emailAddress,
              ),

              PremiumTextField(
                hint:
                "refrral_code_optional".tr,
                icon: Icons.card_giftcard,
                controller:
                controller.referralController,
              ),
              MatrimonialDropdown(
                label: "gender".tr,
                value:
                selectedGender,
                items: const [
                  "Male",
                  "Female",
                  "Other"
                ],
                onChanged:
                    (value) {
                  setState(() {
                    selectedGender =
                        value;
                  });
                },
              ),

              const SizedBox(height: 20),

              Container(
                width: double.infinity,
                height: 58,
                decoration: BoxDecoration(
                  gradient:
                  AppColors.premiumGradient,
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
                child: ElevatedButton(
                  onPressed: () {
                    if(controller.nameController.text.isEmpty){
                      AppDialogs.showErrorDialog(context: context, message: "Enter your full name !");
                    }else if(controller.mobileController.text.isEmpty){
                      AppDialogs.showErrorDialog(context: context, message: "Enter your mobile number !");

                    }else if(controller.emailController.text.isEmpty){
                      AppDialogs.showErrorDialog(context: context, message: "Enter your email Id !");
                    }else if(selectedGender.toString().isEmpty || selectedGender ==null){
                      AppDialogs.showErrorDialog(context: context, message: "Please select your gender !");
                    }else{
                      controller.signup(context,selectedGender.toString());
                    }

                  },

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    Colors.transparent,
                    shadowColor:
                    Colors.transparent,
                  ),

                  child:  Text(
                    "create_account_cap".tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 24),

            ],
          ),
        ),
      ),
    );
  }
}