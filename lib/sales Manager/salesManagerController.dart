import 'dart:io';

import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../features/core/network/apiservices.dart';
import '../utils/app_dialogs.dart';
import '../utils/route_name.dart';
import '../utils/utils.dart';

class SalesManagerController extends GetxController{
  final ApiService apiService=ApiService();



  Future<void> smSignup(String name,String mobile,String email,String refrral,String adhaar,File adhar_img,String pan,File pan_img) async{

    try{
      Utils.showLoading(message: "Loading...");
      CommonResponse response=await apiService.signupSalesManagerApi(name,mobile,email,refrral,adhaar,pan,adhar_img,pan_img);
      print("sm signup_response: ${response.toJson()}");
      Utils.hideLoading();
      if(response.success==true){
        Utils.showSuccess(response.message.toString());
        Get.toNamed(RouteName.otpScreen,arguments: {"mobile":mobile});
        // Get.offNamed(RouteName.sendOtpScreen);
      }else{
        AppDialogs.showErrorDialog(context: Get.context! , message: response.message.toString());
      }
    }catch(e){
      Get.snackbar("Error", "Failed to load Banner");
    }finally{
      Utils.hideLoading();
    }

  }
}