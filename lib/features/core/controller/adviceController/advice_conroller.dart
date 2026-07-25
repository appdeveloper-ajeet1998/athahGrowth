import 'dart:io';

import 'package:athah_growth/features/core/model/advice_category/advice_categoory_response.dart';
import 'package:athah_growth/features/core/model/advice_expert_response/advice_expert_response.dart';
import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/expertDetailsResponse/expertDetils.dart';
import 'package:athah_growth/features/core/model/myExpertResponse/my_exprt_response.dart';
import 'package:athah_growth/features/core/model/sessionbookingResponse/sessionBookingResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../network/apiservices.dart';

class AdviceController extends GetxController{
  var adviceCategory=<Data>[].obs;
  var DropDownadviceCategory=<Data>[].obs;
  var expertData=<ExpertData>[].obs;
  var detailData=Rxn<DetailsData>();
  var myExpert=<MyExpert>[].obs;
  var filteredExpertList = <ExpertData>[].obs;
  final searchController = TextEditingController();
  var expertDetailsData=<DetailsData>[].obs;
  final allBookings = <BookingData>[].obs;
  final pendingBookings = <BookingData>[].obs;
  final completedBookings = <BookingData>[].obs;
  var selectedCategoryId = ''.obs;
  var mobileNo = "".obs;
  var isLoading = false.obs;
  var isExpertLoading = false.obs;
  final ApiService apiService = ApiService();
  TextEditingController expertiseController=TextEditingController();
  TextEditingController experienceController=TextEditingController();
  TextEditingController feeController=TextEditingController();
  TextEditingController descriptionController=TextEditingController();



  @override
  void onInit() {
    super.onInit();
    adviceCategoryApi();
  }

  Future<void> adviceCategoryApi() async {
    try {

      Map<String, String?> user = await MyPreferences.getUserDetails();
      AdviceCategoryResponse response = await apiService.adviceCategory(user['token'].toString());
      print("advice_category response: ${response.toJson()}");
      if (response.success == true) {
        DropDownadviceCategory.assignAll(response!.data as Iterable<Data>);

        adviceCategory.clear();
        adviceCategory.add(Data(
          id: "",
              name: "All",
        ));
        adviceCategory.addAll(response!.data as Iterable<Data>);

        if (adviceCategory.isNotEmpty) {

          selectedCategoryId.value ="";

          /// next API call
          adviceExpert(
              "","","","","");
        }

      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }
  void selectCategory(String categoryId) {

    selectedCategoryId.value = categoryId;

    adviceExpert(categoryId,"","","","");
  }

  void searchExperts(String keyword) {

    if (keyword.trim().isEmpty) {

      expertData.assignAll(filteredExpertList);

      return;
    }

    final search = keyword.toLowerCase();

    expertData.assignAll(

      filteredExpertList.where((e) {

        final fullName =
            e.user?.fullName?.toLowerCase() ?? "";

        final expertise =
            e.expertise?.toLowerCase() ?? "";

        return fullName.contains(search) ||
            expertise.contains(search);

      }).toList(),

    );

  }

  Future<void> adviceExpert(String categoryId,String state,String city,String experience,String feeRange) async {
    try {
      print("categorySelected: "+categoryId);
      isExpertLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      AdviceExpertResponse response = await apiService.adviceExpertApi(categoryId,user['token'].toString(),state,city,experience,feeRange);
      print("advice_expert response: ${response.toJson()}");
      if (response.success == true) {
       // expertData.clear();
        filteredExpertList.assignAll(response.data as Iterable<ExpertData>);
        expertData.assignAll(filteredExpertList);
      } else {
       // expertData.clear();
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      isExpertLoading.value=false;
    }
  }
  Future<void> adviceExpertDetails(String expertId) async {
    try {

      Map<String, String?> user = await MyPreferences.getUserDetails();
      ExpertDetailsResponse response = await apiService.ExpertDetailsApi(expertId,user['token'].toString());
      print("expertDetails_response: ${response.toJson()}");
      if (response.success == true) {
        mobileNo.value=response.data!.expert!.user!.mobile!.toString();
        detailData.value=response.data!;
      } else {
      detailData.value=null;
      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{

    }
  }

  Future<void> applyExpertApi(String state,String city,String category,File video,File image) async {
    Utils.showLoading(
      message: "Applying as Expert...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.applyforAdviceExpertApi(state,city,category,expertiseController.text,int.tryParse(
        experienceController.text.trim(),
      ) ?? 0 ,int.tryParse(
        feeController.text.trim(),
      ) ?? 0,descriptionController.text,image,video,user['token'].toString());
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

  Future<void> bookExpertApi(String time,String expertId,String slot) async {
    Utils.showLoading(
      message: "Booking Session...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.bookAdviceApi(time,expertId,slot,"call",user['token'].toString());
      print("book_session_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        Get.back();
        Utils.showSuccessPopup(Get.context!, response!.message.toString());
      } else {
        Utils.showErrorPopup(Get.context!, response!.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
    }
  }

  Future<void> SessionBookingApi() async {
    Utils.showLoading(
      message: "Please wait...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MySessionBookingResponse response = await apiService.mySessionBookingApi(user['token'].toString());
      print("booking_session_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        allBookings.assignAll(response.data ?? []);

        pendingBookings.assignAll(
          allBookings.where(
                (e) => e.status?.toLowerCase() == "pending",
          ),
        );

        completedBookings.assignAll(
          allBookings.where(
                (e) => e.status?.toLowerCase() == "completed",
          ),
        );
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
    }
  }

  Future<void> giveExpertReviewApi(String rating,String review,String bookingId) async {
    Utils.showLoading(
      message: "Giving review...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.giveReviewApi(rating,review,bookingId,user['token'].toString());
      print("review_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        SessionBookingApi();
        Utils.showSuccess("Review given...");
      } else {
        Utils.showErrorPopup(Get.context!, response!.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
    }
  }

  Future<void> myAddedExpertApi() async {
    try {
      isLoading.value=true;
      Map<String, String?> user = await MyPreferences.getUserDetails();
      MyExpertResponse response = await apiService.myExpertApi(user['token'].toString());
      print("my expert response: ${response.toJson()}");
      if (response.success == true) {
        myExpert.assignAll(response.data as Iterable<MyExpert>);
      } else {

      }
    } catch (e) {
      print("Error fetching states: $e");
      Get.snackbar("Error", "Failed to load states");
    }finally{
      isLoading.value=false;
    }
  }

  Future<void> scheduleMyMetingApi(String url,String startDate,String endDate,String desc,String expId) async {
    Utils.showLoading(
      message: "Giving review...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.scheduleMeetingApi(url,startDate,endDate,desc,expId,user['token'].toString());
      print("scheduleMeeting_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        myAddedExpertApi();
        Get.back();
        Utils.showSuccess("meeting_scheduled".tr);
      } else {
        Utils.showErrorPopup(Get.context!, response!.message.toString());
      }
    } catch (e) {
      print("Error fetching : $e");
    }
  }
  Future<void> updateMyMetingApi(String url,String startDate,String endDate,String desc,String scheduleId) async {
    Utils.showLoading(
      message: "Giving review...",
    );
    try {
      Map<String, String?> user = await MyPreferences.getUserDetails();
      CommonResponse response = await apiService.updateScheduleMeetingApi(url,startDate,endDate,desc,scheduleId,user['token'].toString());
      print("Re-scheduleMeeting_response: ${response.toJson()}");
      Utils.hideLoading();
      if (response.success == true) {
        myAddedExpertApi();
        Get.back();
        Utils.showSuccess("meeting_re_scheduled".tr);
      } else {
        Utils.showErrorPopup(Get.context!, response!.message.toString());
      }
    } catch (e) {
      print("Error fetching states: $e");
    }
  }


}