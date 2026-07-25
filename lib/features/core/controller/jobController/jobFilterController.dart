import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../model/advice_category/advice_categoory_response.dart';
import '../../model/city_response/city_response.dart';
import '../../model/state_response/state_response.dart';
import '../../model/subCategoryResponse/subCategoryResponse.dart';
import '../../network/apiservices.dart';

class JobFilterController extends  GetxController{
  final ApiService apiService = ApiService();

  final experienceController=TextEditingController();
  /// State

  var statesList = <String>[].obs;
  var citiesList = <String>[].obs;

  RxString selectedState = "".obs;

  RxString selectedCity = "".obs;

  /// Category

  RxList<Data> categories = <Data>[].obs;


  RxString selectedCategory = "".obs;

  RxString selectedSubCategory = "".obs;

  /// Price

  RxDouble minPrice = 0.0.obs;

  RxDouble maxPrice = 100000.0.obs;

  /// Sort

  RxString sortBy = "".obs;

  void resetFilters() {

    selectedState.value = "";

    selectedCity.value = "";

    selectedCategory.value = "";

    selectedSubCategory.value = "";

    citiesList.clear();

    minPrice.value = 0;

    maxPrice.value = 100000;

    sortBy.value = "";


    Get.find<JobController>()
        .getJobsByCategory(
        "",
        "",
        "",
       "",
       ""
    );

    Get.back();
  }
  void applyFilters() {
    String priceRange =
        "${minPrice.value.toInt()}-${maxPrice.value.toInt()}";
     Get.find<JobController>()
        .getJobsByCategory(
         selectedCategory.value,
     selectedState.value,
     selectedCity.value,
     experienceController.text,
        priceRange
    );

     Get.back();

  }


  @override
  void onInit() {
    super.onInit();
    StateApi();
    getCategories();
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


  Future<void> getCategories() async {
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      AdviceCategoryResponse response = await apiService.adviceCategory(user['token'].toString());
      print("advice_category response: ${response.toJson()}");
      if (response.success == true) {
        categories.addAll(response!.data as Iterable<Data>);
      } else {
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }




}