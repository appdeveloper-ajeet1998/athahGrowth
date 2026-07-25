import 'package:athah_growth/features/core/model/signupResponse/signup_response.dart';
import 'package:athah_growth/features/core/model/verifyOtpResponse/verify_otp_response.dart';
import 'package:athah_growth/features/core/network/apiservices.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/loaderController.dart';
import 'package:athah_growth/utils/mypreferences.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../utils/utils.dart';
import '../model/loginResponse/loginResponse.dart';
import '../model/welcome_response/welcomeResponse.dart';

class OnBoardingController extends GetxController{

final TextEditingController mobileController=TextEditingController();
final TextEditingController nameController=TextEditingController();
final TextEditingController emailController=TextEditingController();
final TextEditingController referralController=TextEditingController();
final TextEditingController otpController=TextEditingController();
final ApiService apiService=ApiService();
LoaderController controller=Get.put(LoaderController());
var resetCounter = false.obs;
var welcomeList=<ListData>[].obs;

@override
void onInit() {
  super.onInit();
  welcomeApi();
}

Future<void> login() async{
  try{
   Utils.showLoading(message: "Loading...");
    LoginResponse response=await apiService.getLogin(mobileController.text);
    print("login_response: ${response.toJson()}");
    Utils.hideLoading();

    if(response.success==true){
      Utils.showSuccess(response.message.toString());
      Get.toNamed(RouteName.otpScreen,arguments: {"mobile":mobileController.text});
      // Get.offNamed(RouteName.sendOtpScreen);
    }else{
      Get.toNamed(RouteName.signupScreen,arguments: {"mobile":mobileController.text});
    }
  }catch(e){
    Get.snackbar("Error", "Failed to load Banner");
  }finally{
   Utils.hideLoading();
  }

}
Future<void> signup(BuildContext context1,String gender) async{

  try{

    Utils.showLoading(message: "Loading...");
    SignupResponse response=await apiService.getSignup(nameController.text,mobileController.text,emailController.text,"12345678",referralController.text,gender);
    print("login_response: ${response.toJson()}");
    Utils.hideLoading();

    if(response.success==true){
      Utils.showSuccess(response.message.toString());
      Get.toNamed(RouteName.otpScreen,arguments: {"mobile":mobileController.text});
      // Get.offNamed(RouteName.sendOtpScreen);
    }else{
      AppDialogs.showErrorDialog(context: context1 , message: response.message.toString());
    }
  }catch(e){
    Get.snackbar("Error", "Failed to load Banner");
  }finally{
    Utils.hideLoading();
  }

}
Future<void> verifyOtp(BuildContext context1,String mobile) async{
  try{
    Utils.showLoading(message: "Loading...");
    VerifyOtpResponse response=await apiService.getVerifyOp(otpController.text,mobile,Utils.getDeviceId().toString(),"");
    print("otp verification_response: ${response.toJson()}");
    Utils.hideLoading();

    if(response.success==true){
      await MyPreferences.saveUserDetails(userId: response.data!.user!.id.toString(), name: response.data!.user!.fullName.toString(),  mobile: mobile, token: response.data!.token.toString(), referral: response.data!.user!.referralCode.toString(),role: response.data!.user!.role.toString());
      Utils.showSuccess(response.message.toString());
      if(response.data!.user!.role=="sales_executive"){
        Get.offAllNamed(RouteName.salesManagerScreen);
      }else{
        Get.offAllNamed(RouteName.dashboardScreen);
      }

    }else{
      AppDialogs.showErrorDialog(context: context1 , message: response.message.toString());
    }
  }catch(e){
    Get.snackbar("Error", "Failed to load Banner");
  }finally{
    Utils.hideLoading();
  }

}
Future<void> resendOtp(String mobile,BuildContext context1) async{
  try{
    Utils.showLoading(message: "Loading...");
    LoginResponse response=await apiService.getLogin(mobile);
    print("resend_response: ${response.toJson()}");
    Utils.hideLoading();

    if(response.success==true){
      resetCounter.value=true;
      Utils.showSuccess(response.message.toString());
    }else{
      AppDialogs.showErrorDialog(context: context1 , message: response.message.toString());
    }
  }catch(e){
    Get.snackbar("Error", "Failed to load Banner");
  }finally{
    Utils.hideLoading();
  }

}

Future<void> welcomeApi() async {
  try {
    WelcomeResponse response = await apiService.WelcomeApi();
    print("welcome_response: ${response.toJson()}");
    if (response.success == true) {
      welcomeList.assignAll(response!.data as Iterable<ListData>);
    } else {

    }
  } catch (e) {
    print("Error fetching states: $e");
    Get.snackbar("Error", "Failed to load states");
  }finally{

  }
}

}