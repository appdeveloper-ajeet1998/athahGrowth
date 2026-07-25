import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/mtchesListResponse/matchesListResponse.dart';
import 'package:athah_growth/features/core/model/mymatchResponse/myMatchResponse.dart';
import 'package:athah_growth/features/core/model/profile_status_response/profile_status_response.dart';
import 'package:athah_growth/features/core/model/sentReceivedInterestResponse/sentReceiveInterestResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../../../utils/route_name.dart';
import '../../network/apiservices.dart';

class MatchesController extends GetxController{

  RxString filterState = "".obs;
  RxString filterCity = "".obs;

  RxString filterReligion = "".obs;
  RxString filterCast = "".obs;
  RxString filterMaritalStatus = "".obs;

  RxString filterEducation = "".obs;
  RxString filterIncome = "".obs;

  RxString filterHobby = "".obs;
  RxString filterInterest = "".obs;

  RxString filterOccupation = "".obs;
  RxString filterEmploymentType = "".obs;


  final ApiService apiService=ApiService();
  var resetCounter = false.obs;
  var matchesList=<Matches>[].obs;
  var filteredMatchList = <Matches>[].obs;
  final searchController = TextEditingController();
  var sentList=<Sent>[].obs;
  var receivedList=<Received>[].obs;
  var myConnectionList=<MyConnection>[].obs;
  var isLoading = false.obs;

  void searchMatch(String keyword) {

    if (keyword.isEmpty) {

      matchesList.assignAll(filteredMatchList);

    } else {
      matchesList.assignAll(
        filteredMatchList.where((e) {

          return e.fullName!
              .toLowerCase()
              .contains(keyword.toLowerCase()) ||

          e.profile!.currentCity.toString().toLowerCase()
              .contains(keyword.toLowerCase()) ||

              e.profile!.occupation.toString().toLowerCase()
                  .contains(keyword.toLowerCase());

        }
        ).toList(),
      );

    }

  }

  Future<void> matchesApi(String filter) async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MatchetListResponse response = await apiService.MatchesApi(
        1,
        20,
        filter,
        user['token'].toString(),

        state: filterState.value,

        city: filterCity.value,

        religion: filterReligion.value,

        caste: filterCast.value,

        maritalStatus: filterMaritalStatus.value,

        education: filterEducation.value,

        income: filterIncome.value,

        hobby: filterHobby.value,

        interest: filterInterest.value,

        occupation: filterOccupation.value,

        employmentType: filterEmploymentType.value,
      );
      print("matches_response: ${response.toJson()}");

      if (response.success == true) {
        filteredMatchList.assignAll(response.data?.matches ?? [],);
        matchesList.assignAll(
         filteredMatchList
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

  Future<void> profileStausApi(String type,String userId,String mobile) async {
    try {
      Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      ProfileStatusResponse response = await apiService.ProfileStatusApi(user['token'].toString());
      print("matches_response: ${response.toJson()}");

      Utils.hideLoading();
      if (response.success == true) {
      if(response.data!.isProfileComplete==true && response.data!.hasActiveSubscription==true){
        if(type=="chat"){
         Utils.openWhatsApp(mobile);
        }else if(type=="call"){
          Utils.makeCall(mobile);
        }else{
          sendMatchApi(userId);
        }
      }else if(response.data!.isProfileComplete==true && response.data!.hasActiveSubscription==false){
       Utils.showSuccess("Please get subscription !");
        Get.toNamed(
          RouteName.subscriptionScreen,
        );
      }else if(response.data!.isProfileComplete==false && response.data!.hasActiveSubscription==true){
        Utils.showSuccess("Please complete your profile !");
        Get.toNamed(RouteName.matrimonialHomeScreen);
      }else if(response.data!.isProfileComplete==false && response.data!.hasActiveSubscription==false){
        Utils.showSuccess("Please complete your profile !");
        Get.toNamed(RouteName.matrimonialHomeScreen);
      }
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> sendMatchApi(String matchId) async {
    try {
      Utils.showLoading(message: "Sending Interest...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.SendInterestApi(matchId,user['token'].toString());
      print("Send matches_response: ${response.toJson()}");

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

  Future<void> sentReceiveApi() async {
    try {
     // isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      SentReceivedInterestResponse response = await apiService.sentReceiveInterestApi(user['token'].toString());
      print("sent_received_response: ${response.toJson()}");

      if (response.success == true) {
        sentList.assignAll(
          response.data?.sent as Iterable<Sent>,
        );
        receivedList.assignAll(
          response.data?.received as Iterable<Received>,
        );
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
     // isLoading.value=false;
    }
  }

  Future<void> myMatchUserApi() async {
    try {
      // isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MyMatchResponse response = await apiService.myMatchApi(user['token'].toString());
      print("myMatch_response: ${response.toJson()}");

      if (response.success == true) {
        myConnectionList.assignAll(
         response.data as Iterable<MyConnection>,
        );

      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      // isLoading.value=false;
    }
  }

  Future<void> acceptRejectInterestApi(String status,String interestId) async {
    try {
      // isLoading.value=true;
      Utils.showLoading(message: "Please wait...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.acceptRejectInterestApi(status,interestId,user['token'].toString());
      print("accept_reject_response: ${response.toJson()}");

      Utils.hideLoading();
      if (response.success == true) {
        Utils.showSuccess("Request accepted !");
        sentReceiveApi();
      } else {
        Utils.showError(response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      // isLoading.value=false;
    }
  }

}