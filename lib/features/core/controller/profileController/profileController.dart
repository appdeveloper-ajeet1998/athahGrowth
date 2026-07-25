import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/profileResponse/profileResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../network/apiservices.dart';

class ProfileController extends GetxController{
  final ApiService apiService=ApiService();

  var user = Rxn<User>();
  var profile = Rxn<Profile>();

  var  profileImage="".obs;
  var  fullName="".obs;
  var  emailId="".obs;
  var  mobileNo="".obs;
  var  referralCode="".obs;
  var  kycStatus=false.obs;


  Future<void> userProfileApi() async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      ProfileResponse response = await apiService.profileApi(user['token'].toString());
      print("profile_response: ${response.toJson()}");
      if (response.success == true) {
       fullName.value=response.data!.user!.fullName.toString();
       mobileNo.value=response.data!.user!.mobile.toString();
       emailId.value=response.data!.user!.email.toString();
       referralCode.value=response.data!.user!.referralCode.toString();
       if(response.data!.profile!.selfie ==null){
         profileImage.value="https://images.unsplash.com/photo-1511707171634-5f897ff02aa9";
       }else{
         profileImage.value=response.data!.profile!.selfie.toString();
       }

       if(response.data!.user!.kycStatus=="verified"){
         kycStatus.value=true;
       }else{
         kycStatus.value=false;
       }
      } else {
     Utils.showError("Something went wrong");
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
    }
  }

  Future<void> investmentApi(String name,String mobile,String email,String investment,String description) async {
    try {
      Utils.showLoading(message: "Please wait...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.invstmentApi(name,mobile,email,investment,description,user['token'].toString());
      print("investment_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Get.back();
        Utils.showSuccessPopup(Get.context!,response.message.toString());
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