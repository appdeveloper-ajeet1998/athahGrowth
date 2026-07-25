import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/responseReferral/responseReferral.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../network/apiservices.dart';

class ReferralController extends GetxController{
  final ApiService apiService=ApiService();
  var referralList=<Referrals>[].obs;
  var withdrawalList=<Withdrawals>[].obs;
  var walletAmount="".obs;
  var referralSize="".obs;
  var referralCode="".obs;
  var totalEarning="".obs;
  var totalWithdraw="".obs;

  @override
  void onInit() {
    super.onInit();
    ReferralApi();
  }
  Future<void> ReferralApi() async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MyReferralResponse response = await apiService.myReferralApi(user['token'].toString());
      print("referral_response: ${response.toJson()}");
      if (response.success == true) {
        referralList.assignAll(response.data!.referrals as Iterable<Referrals>);
        withdrawalList.assignAll(response.data!.withdrawals as Iterable<Withdrawals>);
        walletAmount.value=response.data!.availableBalance.toString();
        referralSize.value=response.data!.referrals!.length.toString();
        referralCode.value=response.data!.referralCode.toString();
        totalEarning.value=response.data!.totalEarned.toString();
        totalWithdraw.value=response.data!.totalWithdrawn.toString();
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> WithdrawMoneyApi(int amount,String upiId,String name) async {
    try {
      Utils.showLoading(message: "Please wait...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.withdrawApi(amount,upiId,name,user['token'].toString());
      print("withdrawal response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Utils.showSuccess(response.message.toString());
      } else {
        Utils.showError(response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

}