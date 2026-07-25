import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';

import '../../../../utils/mypreferences.dart';
import '../../model/city_response/city_response.dart';
import '../../model/market_place_category_response/market_placeCategoryReaponae.dart';
import '../../model/state_response/state_response.dart';
import '../../model/subCategoryResponse/subCategoryResponse.dart';
import '../../network/apiservices.dart';
import 'marketPlaceController.dart';

class MarketplaceFilterController extends GetxController {

  final ApiService apiService = ApiService();

  /// State

  var statesList = <String>[].obs;
  var citiesList = <String>[].obs;

  RxString selectedState = "".obs;

  RxString selectedCity = "".obs;

  /// Category

  RxList<CategoryData> categories = <CategoryData>[].obs;

  RxList<SubCategoryData> subCategories =
      <SubCategoryData>[].obs;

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

    subCategories.clear();

    minPrice.value = 0;

    maxPrice.value = 100000;

    sortBy.value = "";

    Get.find<MarketplaceController>()
        .getProductsByCategory(
        "",
        "",
        "",
        "",
        "",
        "",
        ""
    );
    Get.back();

  }
  void applyFilters() {
    String min = "${minPrice.value.toInt()}";
    String max = "${maxPrice.value.toInt()}";

    Get.find<MarketplaceController>()
        .getProductsByCategory(
      selectedCategory.value,
    selectedSubCategory.value,
    selectedState.value,
    selectedCity.value,
    sortBy.value,
    min,
    max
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
      MarketplaceCategoryResponse response =
      await apiService.MarketPlaceCategoryApi();

      if (response.success == true) {
        categories.addAll(response.data ?? []);
      }
    } catch (e) {
      print(e);
    } finally {

    }
  }

  Future<void> getSubCategories(String catId) async {
    try {
      Map<String, String?> user =
      await MyPreferences.getUserDetails();
      SubCategoryResponse response =
      await apiService.getSubCategoryApi(catId,user['token'].toString());
      if (response.success == true) {
        subCategories.assignAll(
            response.data ?? []);
      }
    } catch (e) {
      print(e);
    } finally {
    }
  }

}