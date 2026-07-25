import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../model/city_response/city_response.dart';
import '../../model/state_response/state_response.dart';
import '../../network/apiservices.dart';

class MatrimonyFilterController extends GetxController {
  final ApiService apiService = ApiService();

  ///-------------------------
  /// STATE & CITY
  ///-------------------------

  RxList<String> statesList = <String>[].obs;
  RxList<String> citiesList = <String>[].obs;

  RxString selectedState = "".obs;
  RxString selectedCity = "".obs;

  ///-------------------------
  /// RELIGION
  ///-------------------------

  final List<String> religions = [
    "Hindu",
    "Muslim",
    "Sikh",
    "Christian",
    "Jain",
    "Buddhist",
    "Others",
  ];

  RxString selectedReligion = "".obs;

  ///-------------------------
  /// CAST
  ///-------------------------

  final List<String> castList = [
    "General",
    "OBC",
    "SC",
    "ST",
    "Others",
  ];

  RxString selectedCast = "".obs;

  ///-------------------------
  /// MARITAL STATUS
  ///-------------------------

  final List<String> maritalStatusList = [
    "never_married",
    "Divorced",
    "Widowed",
    "Separated",
  ];

  RxString selectedMaritalStatus = "".obs;

  ///-------------------------
  /// EDUCATION
  ///-------------------------

  final List<String> educationList = [
    "10th",
    "12th",
    "Diploma",
    "Graduate",
    "Post Graduate",
    "Doctorate",
    "Others",
  ];

  RxString selectedEducation = "".obs;

  ///-------------------------
  /// INCOME
  ///-------------------------

  final List<String> incomeList = [
    "Below 3 Lakh",
    "3 - 5 Lakh",
    "5 - 10 Lakh",
    "10 - 15 Lakh",
    "15 - 25 Lakh",
    "25 - 50 Lakh",
    "50 Lakh+",
  ];

  RxString selectedIncome = "".obs;

  ///-------------------------
  /// HOBBIES
  ///-------------------------

  final List<String> hobbiesList = [
    "Reading",
    "Travelling",
    "Music",
    "Sports",
    "Cooking",
    "Photography",
    "Fitness",
    "Movies",
    "Gaming",
    "Dancing",
  ];

  RxString selectedHobby = "".obs;

  ///-------------------------
  /// INTERESTS
  ///-------------------------

  final List<String> interestList = [
    "Business",
    "Technology",
    "Fitness",
    "Movies",
    "Art",
    "Fashion",
    "Finance",
    "Spirituality",
  ];

  RxString selectedInterest = "".obs;

  ///-------------------------
  /// OCCUPATION
  ///-------------------------

  final List<String> occupationList = [
    "Software Engineer",
    "Doctor",
    "Teacher",
    "Business",
    "Government Job",
    "Banking",
    "CA",
    "Lawyer",
    "Architect",
    "Other",
  ];

  RxString selectedOccupation = "".obs;

  ///-------------------------
  /// EMPLOYMENT TYPE
  ///-------------------------

  final List<String> employmentTypeList = [
    "Private",
    "Government",
    "Self Employed",
    "Business",
    "Freelancer",
    "Student",
  ];

  RxString selectedEmploymentType = "".obs;

  @override
  void onInit() {
    super.onInit();

    stateApi();
  }

  ///------------------------------------
  /// STATE API
  ///------------------------------------

  Future<void> stateApi() async {
    try {
      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      StateResponse response =
      await apiService.stateApi(
        user['token'].toString(),
      );

      if (response.success == true) {
        statesList.assignAll(
          response.data ?? [],
        );
      }
    } catch (e) {
      print(e);
    }
  }

  ///------------------------------------
  /// CITY API
  ///------------------------------------

  Future<void> getCities(String state) async {
    try {
      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      CityResponse response =
      await apiService.cityApi(
        user['token'].toString(),
        state,
      );

      if (response.success == true) {
        citiesList.clear();

        citiesList.assignAll(
          response.data ?? [],
        );
      }
    } catch (e) {
      print(e);
    }
  }

  ///------------------------------------
  /// RESET FILTER
  ///------------------------------------

  void resetFilters() {
    selectedState.value = "";
    selectedCity.value = "";

    selectedReligion.value = "";
    selectedCast.value = "";
    selectedMaritalStatus.value = "";

    selectedEducation.value = "";
    selectedIncome.value = "";

    selectedHobby.value = "";
    selectedInterest.value = "";

    selectedOccupation.value = "";
    selectedEmploymentType.value = "";

    citiesList.clear();

    final matrimonialController =
    Get.find<MatchesController>();

    matrimonialController.filterState.value =
        selectedState.value;

    matrimonialController.filterCity.value =
        selectedCity.value;

    matrimonialController.filterReligion.value =
        selectedReligion.value;

    matrimonialController.filterCast.value =
        selectedCast.value;

    matrimonialController.filterMaritalStatus.value =
        selectedMaritalStatus.value;

    matrimonialController.filterEducation.value =
        selectedEducation.value;

    matrimonialController.filterIncome.value =
        selectedIncome.value;

    matrimonialController.filterHobby.value =
        selectedHobby.value;

    matrimonialController.filterInterest.value =
        selectedInterest.value;

    matrimonialController.filterOccupation.value =
        selectedOccupation.value;

    matrimonialController.filterEmploymentType.value =
        selectedEmploymentType.value;

    matrimonialController.matchesApi("all");

    Get.back();

  }

  ///------------------------------------
  /// APPLY FILTER
  ///------------------------------------

  void applyFilters() {

    final matrimonialController =
    Get.find<MatchesController>();

    matrimonialController.filterState.value =
        selectedState.value;

    matrimonialController.filterCity.value =
        selectedCity.value;

    matrimonialController.filterReligion.value =
        selectedReligion.value;

    matrimonialController.filterCast.value =
        selectedCast.value;

    matrimonialController.filterMaritalStatus.value =
        selectedMaritalStatus.value;

    matrimonialController.filterEducation.value =
        selectedEducation.value;

    matrimonialController.filterIncome.value =
        selectedIncome.value;

    matrimonialController.filterHobby.value =
        selectedHobby.value;

    matrimonialController.filterInterest.value =
        selectedInterest.value;

    matrimonialController.filterOccupation.value =
        selectedOccupation.value;

    matrimonialController.filterEmploymentType.value =
        selectedEmploymentType.value;

   matrimonialController.matchesApi("all");

    Get.back();
  }
}