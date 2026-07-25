import 'package:athah_growth/features/core/model/CeatePayment/createPaymentResponse.dart';
import 'package:athah_growth/features/core/model/CeatePayment/erifyPayment.dart';
import 'package:athah_growth/features/core/model/subscriptionResponse/subscription_response.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../model/mySubscriptionResponse/mySubscription.dart';
import '../../network/apiservices.dart';

class SubscriptionController extends GetxController{
  final ApiService apiService=ApiService();
  var planList=<Data>[].obs;
  var createOrderList=<CreateData>[].obs;
  var isLoading=false.obs;

  RxBool hasSubscription = false.obs;

  MyData? currentSubscription;

  @override
  Future<void> onInit() async {
    super.onInit();

    await Future.wait([
    MyplanApi(),
    planApi(),
    ]);
  }

  Future<void> planApi() async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      SubscriptionResponse response = await apiService.subscriptionPlanApi(user['token'].toString());
      print("all plan_response: ${response.toJson()}");
      if (response.success == true) {
        planList.assignAll(
          response.data ?? [],
        );
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      isLoading.value=false;
    }
  }
  Future<void> MyplanApi() async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MySubscriptionResponse response = await apiService.mySubscriptionApi(user['token'].toString());
      print("my plan_response: ${response.toJson()}");
      if (response.success == true) {
        currentSubscription = response.data;
        hasSubscription.value = true;
      } else {
        hasSubscription.value = false;
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
      hasSubscription.value = false;
    }finally{
      isLoading.value=false;
    }
  }

  Future<void> CreteOrderApi(String planId) async {
    try {
     Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CreatePaymentResponse response = await apiService.CreatePaymentApi("subscription",planId,"","razorpay","",user['token'].toString());
      print("matches_response: ${response.toJson()}");

      Utils.hideLoading();
      if (response.success == true) {
        ConfirmOrderApi(response.data!.paymentId.toString(),response.data!.gatewayOrderId.toString());
      } else {
      Utils.showError("Something went wrong !");
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> ConfirmOrderApi(String pymentID,String gatewayId) async {
    try {
      Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      VerifyPaymentPaymentResponse response = await apiService.verifyPaymentApi(pymentID,gatewayId,true,user['token'].toString());
      print("matches_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Utils.showSuccessPopup(Get.context!, response.message.toString());
        planApi();
        MyplanApi();
      } else {
        Utils.showError("Something went wrong !");
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }
}