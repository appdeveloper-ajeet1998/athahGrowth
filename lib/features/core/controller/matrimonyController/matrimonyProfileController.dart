import 'dart:io';

import 'package:athah_growth/features/core/model/city_response/city_response.dart';
import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/profileProgressResponse/profileProgressResponse.dart';
import 'package:athah_growth/features/core/model/state_response/state_response.dart';
import 'package:athah_growth/utils/app_dialogs.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../network/apiservices.dart';

class MatrimonyProfileController extends GetxController{
  final ApiService apiService=ApiService();
  var progressList=<Data>[].obs;
  var statesList = <String>[].obs;
  var citiesList = <String>[].obs;

  var selectedState = ''.obs;
  var selectedCity = ''.obs;
  TextEditingController companyName=TextEditingController();
  TextEditingController designation=TextEditingController();
  TextEditingController workLocation=TextEditingController();
  TextEditingController aboutMe=TextEditingController();
  TextEditingController fullName=TextEditingController();
  TextEditingController degree=TextEditingController();
  TextEditingController country=TextEditingController();
  TextEditingController city=TextEditingController();

  RxInt profile_percentage=0.obs;
  RxInt percentage=0.obs;
  RxString section_label="".obs;
  RxInt completed_count=0.obs;
  RxInt pending_count=0.obs;
  RxBool personal_completed=false.obs;
  RxBool career_completed=false.obs;
  RxBool lifesyle_completed=false.obs;
  RxBool photos_completed=false.obs;
  RxBool doc_completed=false.obs;
  RxBool verification_completed=false.obs;

  var isExpertLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    StateApi();
  }

  Future<void> careerApi(BuildContext context,String occupation,String income,String exp,String type) async {
    try {
      Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.updateCareerApi(occupation,companyName.text,designation.text,income,workLocation.text,exp,type,user['token'].toString());
      print("addCareer_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Utils.showPopupAndGoBack(context, response.message.toString(), RouteName.matrimonialHomeScreen);
      } else {
      AppDialogs.showErrorDialog(context: context, message: response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }
  Future<void> personlityApi(BuildContext context,List<String> hobby,List<String> interest,List<String> language,String diet,String smoking,String drinking) async {
    try {
      Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.personalityAndLifeCycleApi(aboutMe.text,hobby,interest,language,diet,smoking,drinking,user['token'].toString());
      print("personality_and_lifestyle_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Utils.showPopupAndGoBack(context, response.message.toString(), RouteName.matrimonialHomeScreen);
      } else {
        AppDialogs.showErrorDialog(context: context, message: response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> uploadPotosApi(File? profile,List<File> additional) async {
    Map<String, String?> user = await MyPreferences.getUserDetails();
    try {
      Utils.showLoading(message: "Loading...");
      CommonResponse response = await apiService.photosApi( profile,additional,user['token'].toString());

      print("Add Photos response: ${response.toJson()}");
      // NomineeListApi();
      // Get.offAllNamed(RouteName.homeScreen);
      Utils.hideLoading();
      if(response.success==true){
        Utils.showPopupAndGoBack(Get.context!, response.message.toString(),RouteName.matrimonialHomeScreen);
      }else{
        AppDialogs.showErrorDialog(context: Get.context!, message: response.message.toString());
      }

    } catch (e) {
      Utils.hideLoading();
      Get.snackbar("Exception", "${e.toString()}");
    }
  }
  Future<void> docvarificationApi(File? adahr,File? pan,File? passport,List<File> additional) async {
    Map<String, String?> user = await MyPreferences.getUserDetails();
    try {
      Utils.showLoading(message: "Loading...");
      CommonResponse response = await apiService.VerificationDocApi( adahr,pan,passport, additional,user['token'].toString());

      print("Add Photos response: ${response.toJson()}");
      // NomineeListApi();
      // Get.offAllNamed(RouteName.homeScreen);
      Utils.hideLoading();
      if(response.success==true){
        Get.back();
        Utils.showSuccessPopup(Get.context!, response.message.toString());
      }else{
        AppDialogs.showErrorDialog(context: Get.context!, message: response.message.toString());
      }
    } catch (e) {
      Get.snackbar("Exception", "${e.toString()}");
    }finally{

    }
  }

  Future<void> progressApi() async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      ProfileProgressResponse response = await apiService.ProfileProgreeeApi(user['token'].toString());
      print("profile_progress_response: ${response.toJson()}");
      if (response.success == true) {
       // progressList.assignAll(response!.data as Iterable<Data>);

        profile_percentage.value=response!.data!.profileStrength!;
        section_label.value=response!.data!.sectionsCompletedLabel!;
        completed_count.value=response!.data!.completedCount!;
        pending_count.value=response!.data!.pendingCount!;

        personal_completed.value=response!.data!.sections![0].completed!;
        career_completed.value=response!.data!.sections![1].completed!;
        lifesyle_completed.value=response!.data!.sections![2].completed!;
        photos_completed.value=response!.data!.sections![3].completed!;
        doc_completed.value=response!.data!.sections![4].completed!;

        if(response!.data!.sections![4].status!.toLowerCase()=="pending"){
          verification_completed.value=false;
        }else{
          verification_completed.value=true;
        }

        if(personal_completed.value==true && career_completed.value==true && lifesyle_completed.value==true && photos_completed.value==true && doc_completed.value==true){
       percentage.value=100;
        }else if(personal_completed.value==true && career_completed.value==true && lifesyle_completed.value==true && photos_completed.value==true && doc_completed.value==false){
          percentage.value=80;
        }else if(personal_completed.value==true && career_completed.value==true && lifesyle_completed.value==true && photos_completed.value==false && doc_completed.value==false){
          percentage.value=60;
        }else if(personal_completed.value==true && career_completed.value==true && lifesyle_completed.value==false && photos_completed.value==false && doc_completed.value==false){
          percentage.value=40;
        }else if(personal_completed.value==true && career_completed.value==false && lifesyle_completed.value==false && photos_completed.value==false && doc_completed.value==false){
          percentage.value=20;
        }else{
          percentage.value=0;
        }

      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> personalDetailsApi(BuildContext context,String gender,String dob,String religion,String community,String motherToune,String height,String maritial,String createdFor,String degree1,String occupation) async {
    try {
      Utils.showLoading(message: "Loading...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.updatePersonalDetailsApi(fullName.text,gender,dob,religion,community,motherToune,height,maritial,createdFor,"India",selectedState.value,selectedCity.value,degree.text,occupation,user['token'].toString());
      print("add_personal_details_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Get.back();
        Utils.showSuccessPopup(context, response.message.toString());
      } else {
        AppDialogs.showErrorDialog(context: context, message: response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> StateApi() async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      StateResponse response = await apiService.stateApi(user['token'].toString());
      print("profile_progress_response: ${response.toJson()}");
      if (response.success == true) {
        // progressList.assignAll(response!.data as Iterable<Data>);
        statesList.assignAll(response.data ?? []);

      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> getCities(String state) async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CityResponse response = await apiService.cityApi(user['token'].toString(),state);
      print("profile_progress_response: ${response.toJson()}");
      if (response.success == true) {
        // progressList.assignAll(response!.data as Iterable<Data>);
        citiesList.clear();
        citiesList.assignAll(response.data ?? []);
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }


}