import 'dart:io';

import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../utils/mypreferences.dart';
import '../../../../utils/utils.dart';
import '../../model/commonResponse/commonResponse.dart';
import '../../network/apiservices.dart';

class KycController extends GetxController{
  final ApiService apiService = ApiService();


  Future<void> submitKyc({
    required String docType,
    required String docNumber,
    required File front,
    required File back,
    required File selfie,
  }) async {

    try {

      Utils.showLoading(
        message: "Uploading KYC...",
      );

      Map<String,String?> user =
      await MyPreferences.getUserDetails();

      CommonResponse response =
      await apiService.updateKYCApi(
        token: user['token']!,
        docType: docType,
        docNumber: docNumber,
        front: front,
        back: back,
        selfie: selfie,
      );

      Utils.hideLoading();

      if(response.success == true){
        Get.back();
        Utils.showSuccessPopup(Get.context!, response.message.toString());

      }else{
        Utils.showErrorPopup(Get.context!, response.message.toString());
      }

    }catch(e){

      Utils.hideLoading();

      Get.snackbar(
        "Exception",
        e.toString(),
      );
    }
  }

}