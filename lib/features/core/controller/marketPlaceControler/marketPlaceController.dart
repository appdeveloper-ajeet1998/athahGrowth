import 'dart:io';

import 'package:athah_growth/features/core/model/commonResponse/commonResponse.dart';
import 'package:athah_growth/features/core/model/myProductResponse/myProductResponse.dart';
import 'package:athah_growth/features/core/model/productDetailsResponse/productDetailsResponse.dart';
import 'package:athah_growth/features/core/model/subCategoryResponse/subCategoryResponse.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../../../../utils/mypreferences.dart';
import '../../../../utils/utils.dart';
import '../../model/category_wise_productResponse/productResponse.dart';
import '../../model/market_place_category_response/market_placeCategoryReaponae.dart';
import '../../network/apiservices.dart';


class MarketplaceController extends GetxController {

  final ApiService apiService = ApiService();


  var products = <Product>[].obs;
  var filteredProductList = <Product>[].obs;
  var myProducts = <MyProducts>[].obs;
  final searchController = TextEditingController();
  final unitController = TextEditingController();

  var isProductLoading = false.obs;

  var isLoading = false.obs;

  var categories = <CategoryData>[].obs;
  // Marketplace Sub Categories
  var subCategories = <SubCategoryData>[].obs;

  var selectedSubCategoryId = ''.obs;

  var isSubCategoryLoading = false.obs;


  var DropDowncategories = <CategoryData>[].obs;

  var selectedCategoryId = ''.obs;

  final productDetails = Rxn<ProductDetails>();

  @override
  void onInit() {
    super.onInit();
    getCategories();
  }

  void searchProducts(String keyword) {

    if (keyword.isEmpty) {

      products.assignAll(filteredProductList);

    } else {
      products.assignAll(
        filteredProductList.where((e) =>
        (e.title ?? "")
            .toLowerCase()
            .contains(keyword.toLowerCase()) ||
            (e.city ?? "")
                .toLowerCase()
                .contains(keyword.toLowerCase()))
            .toList(),
      );

    }

  }

  Future<void> getProductDetails(String productId) async {
    try {
      isProductLoading.value = true;

      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      ProductDetailsResponse response =
      await apiService.productDetaisApi(productId,
        user['token'].toString(),
      );

      print("Product details response: ${response.toJson()}");

      if (response.success == true) {
        productDetails.value=response.data!;
      } else {

      }

    } catch (e) {
      print(
        "Product Error : $e",
      );

    } finally {
      isProductLoading.value = false;
    }
  }
  Future<void> getMyProduct() async {
    try {
      isProductLoading.value = true;

      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      MyProductResponse response =
      await apiService.myProductApi(
        user['token'].toString(),
      );

      print("My Product response: ${response.toJson()}");

      if (response.success == true) {
        myProducts.assignAll(
          response.data?.products ?? [],
        );



      } else {

      }

    } catch (e) {
      print(
        "Product Error : $e",
      );

    } finally {
      isProductLoading.value = false;
    }
  }

  Future<void> markSoldApi(String productid) async {
    try {
      Utils.showLoading(message: "Please wait...");
      Map<String, String?> user =
      await MyPreferences.getUserDetails();
      CommonResponse response =
      await apiService.markAsSoldApi(productid, user['token'].toString());
      print("mark sold Product response: ${response.toJson()}");
       Utils.hideLoading();
      if (response.success == true) {
        Utils.showError(response.message.toString());
        getMyProduct();
      }else{
        Utils.showError(response.message.toString());
      }
    } catch (e) {
      print(e);
    } finally {

    }
  }
  Future<void> deleteProductApi(String productid) async {
    try {
      Utils.showLoading(message: "Please wait...");
      Map<String, String?> user =
      await MyPreferences.getUserDetails();
      CommonResponse response =
      await apiService.deleteProductApi(productid, user['token'].toString());
      print("delete Product response: ${response.toJson()}");
       Utils.hideLoading();
      if (response.success == true) {
        Utils.showError(response.message.toString());
        getMyProduct();
      }else{
        Utils.showError(response.message.toString());
      }
    } catch (e) {
      print(e);
    } finally {

    }
  }

  Future<void> getCategories() async {
    try {
      isLoading.value = true;

      MarketplaceCategoryResponse response =
      await apiService.MarketPlaceCategoryApi();

      if (response.success == true) {
        DropDowncategories.assignAll(response.data ?? []);
        categories.clear();
        categories.add(
          CategoryData(
            id: "",
            name: "All",
            icon:  "",
            module: ""
          ),
        );


        categories.addAll(response.data ?? []);

        getProductsByCategory("","","","","","","");

        // selectedCategoryId.value =
        // response.data!.first.id!;
        //
        // getSubCategories(
        //     selectedCategoryId.value);
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getSubCategories(String catId) async {
    try {
      isLoading.value = true;
      Map<String, String?> user =
      await MyPreferences.getUserDetails();
      SubCategoryResponse response =
      await apiService.getSubCategoryApi(catId,user['token'].toString());

      if (response.success == true) {
        subCategories.clear();

        selectedSubCategoryId.value = "";

        subCategories.assignAll(
            response.data ?? []);

        if(subCategories.isNotEmpty){

          selectedSubCategoryId.value =
          subCategories.first.id!;

          getProductsByCategory(
            catId,
            selectedSubCategoryId.value,
            "",
            "",
            "",
            "",
            ""
          );

        }else{

          products.clear();

        }
      }
    } catch (e) {
      print(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> getProductsByCategory(
      String categoryId,
      String subCatId,
      String state,
      String city,
      String sort,
      String minPrice,
      String maxPrice
      ) async {

    try {
      isProductLoading.value = true;

      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      ProductResponse response =
      await apiService.MarketPlaceProductApi(
        subCatId,
        categoryId,
        user['token'].toString(),
        state,
        city,
        sort,
        minPrice,
        maxPrice
      );
      if (response.success == true) {

        filteredProductList.assignAll( response.data?.products ?? []);

        products.assignAll(
            filteredProductList
        );



        print(
          "Products Count : ${products.length}",
        );

      } else {
        products.clear();
      }

    } catch (e) {
      print(
        "Product Error : $e",
      );

    } finally {
      isProductLoading.value = false;
    }
  }

  void selectCategory(String categoryId) {

    // Update selected category immediately
    selectedCategoryId.value = categoryId;

    // Reset previous subcategory selection
    selectedSubCategoryId.value = "";

    if (categoryId.isEmpty) {

      subCategories.clear();

      getProductsByCategory("", "","","","","","");

      return;
    }

    getSubCategories(categoryId);
  }
  void selectSubCategory(
      String subCategoryId){

    if(selectedSubCategoryId.value ==
        subCategoryId){
      return;
    }

    selectedSubCategoryId.value =
        subCategoryId;

    getProductsByCategory(
      selectedCategoryId.value,
      subCategoryId,
      "",
      "",
      "",
      "",
      ""

    );

  }

  Future<void> sellProductApi({
    required String unit,
    required String state,
    required String city,
    required String title,
    required String description,
    required String price,
    required String categoryId,
    required String subCat,
    required String location,
    required List<File> images,
    required File video,
    required int videoDuration,
  }) async {

    try {

      Utils.showLoading(
        message: "Posting Product...",
      );

      Map<String, String?> user =
      await MyPreferences.getUserDetails();

      final response =
      await apiService.sellProductApi(
        unit: unitController.text+" "+unit,
        token: user['token'] ?? '',
        state: state,
        city: city,
        title: title,
        description: description,
        price: price,
        categoryId: categoryId,
        subCat: subCat,
        location: location,
        images: images,
        video: video,
        videoDuration: videoDuration,
      );

      Utils.hideLoading();


      if (response["success"] == true) {
        Get.back(); // close screen

        Utils.showSuccessPopup(Get.context!, response["message"]);

      } else {
        Utils.showErrorPopup(Get.context!, response["message"]);

      }

    } catch (e) {

      Utils.hideLoading();
      print(e);
    }
  }
}