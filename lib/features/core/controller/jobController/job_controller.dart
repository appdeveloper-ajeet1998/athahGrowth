import 'package:athah_growth/features/core/model/appliedJobResponse/appliedJobResponse.dart';
import 'package:athah_growth/features/core/model/category_wise_job_response/categoryWiseJobResponse.dart';
import 'package:athah_growth/features/core/model/jobDetailsResponse/jobDetailsResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../../../utils/utils.dart';
import '../../model/commonResponse/commonResponse.dart';
import '../../model/market_place_category_response/market_placeCategoryReaponae.dart';
import '../../network/apiservices.dart';

class JobController extends GetxController{
  var isLoading = false.obs;

  var categories = <CategoryData>[].obs;
  var DropDowncategories = <CategoryData>[].obs;
  var jobList = <Jobs>[].obs;
  var filteredJobList = <Jobs>[].obs;
  final searchController = TextEditingController();
  final ApiService apiService = ApiService();
  var selectedCategoryId = ''.obs;
  var isProductLoading = false.obs;
  final jobDetailsList = Rxn<DetailData>();

  final allJobs = <AppliedJob>[].obs;

  final appliedJobs = <AppliedJob>[].obs;

  final savedJobs = <AppliedJob>[].obs;


  @override
  void onInit() {
    super.onInit();
    getCategories();
    appliedAllJobApi();
  }
  Future<void> appliedAllJobApi() async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      AppliedJobResponse response = await apiService.appliedJobApi(user['token'].toString());
      print("Applied Job_response: ${response.toJson()}");
      isLoading.value=false;
      if (response.success == true) {
        allJobs.assignAll(response.data ?? []);
        appliedJobs.assignAll(
          allJobs.where(
                (e) => e.status == "applied",
          ),
        );
        savedJobs.assignAll(
          allJobs.where(
                (e) => e.status == "saved",
          ),
        );
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  void searchJobs(String keyword) {

    if (keyword.isEmpty) {

      jobList.assignAll(filteredJobList);

    } else {
      jobList.assignAll(
        filteredJobList.where((e) {

          return e.title!
              .toLowerCase()
              .contains(keyword.toLowerCase()) ||

          e.city!.toLowerCase()
              .contains(keyword.toLowerCase());

        }
        ).toList(),
      );

    }

  }


  Future<void> getCategories() async {
    try {
      isLoading.value = true;

      MarketplaceCategoryResponse response =
      await apiService.JobCategoryApi();

      if (response.success == true) {

        DropDowncategories.assignAll(response.data ?? []);
        categories.clear();

        categories.add(CategoryData(
          id: "",
          name: "All"
        ));

        categories.addAll(response.data ?? []);

        if (categories.isNotEmpty) {

          selectedCategoryId.value ="";

          /// next API call
          getJobsByCategory(
              "","","","","");
        }
      }else{
        categories.clear();
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }
  void selectCategory(String categoryId) {

    selectedCategoryId.value = categoryId;

    getJobsByCategory(categoryId,"","","","");
  }

  Future<void> getJobsByCategory(
      String categoryId,
      String state,
      String city,
      String experience,
      String salary_range
      ) async {
    try {
      isProductLoading.value = true;

      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      CategoryWiseJobResponse response =
      await apiService.CategoryWiseJobApi(
        categoryId,1,20,
        user['token'].toString(),
        state,city,experience,salary_range
      );

      if (response.success == true) {
        filteredJobList.assignAll(
          response.data!.jobs ?? [],
        );
        jobList.assignAll(filteredJobList);
        print(
          "Products Count : ${response.data?.jobs?.length}",
        );

      } else {
        jobList.clear();
      }

    } catch (e) {
      print(
        "Product Error : $e",
      );

    } finally {
      isProductLoading.value = false;
    }
  }


  Future<void> postJobApi(String title,String desc,String category,String state,String city,String location,String minSalary,String maxSalary,String exp,List<String> skill) async {
    Utils.showLoading(
      message: "Posting Job...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.PostJobApi(title,desc,category,state,city,location,int.tryParse(
        minSalary,
      ) ?? 0 ,int.tryParse(
        maxSalary,
      ) ?? 0,exp,skill,user['token'].toString());
      print("Apply_for_expert_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Get.back();
        Utils.showSuccessPopup(Get.context!, response!.message.toString());
      } else {
        Utils.showErrorPopup(Get.context!, response!.message.toString());
      }
    } catch (e) {
      Utils.hideLoading();
      print("Error fetching states: $e");
    }
  }

  Future<void> JobApplyApi(String jobId) async {
    try {
      Utils.showLoading(message: "Applying Job...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.applyJobApi(jobId,user['token'].toString());
      print("Apply Job_response: ${response.toJson()}");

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

  Future<void> saveJobApi(String jobId) async {
    try {
      Utils.showLoading(message: "Saving Job...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.saveJobApi(jobId,user['token'].toString());
      print("Apply Job_response: ${response.toJson()}");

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

  Future<void> deleteJobApi(String jobId) async {
    try {
      Utils.showLoading(message: "Saving Job...");
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.deletejobApi(jobId,user['token'].toString());
      print("delete Job_response: ${response.toJson()}");

      Utils.hideLoading();
      if (response.success == true) {
        Utils.showSuccess(response.message.toString());
        appliedAllJobApi();
      } else {
        Utils.showError(response.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> detailApi(String JobId) async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      JobDetailsResponse response = await apiService.jobDetailsApi(JobId,user['token'].toString());
      print("job Details_response: ${response.toJson()}");
      if (response.success == true) {
        jobDetailsList.value = response.data!;
      } else {
        jobDetailsList.value=null;
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      isLoading.value=false;
    }
  }
}