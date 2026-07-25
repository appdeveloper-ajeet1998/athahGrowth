import 'dart:io';

import 'package:athah_growth/features/core/controller/subscriptionController/SubscriptionController.dart';
import 'package:athah_growth/features/signup_screen.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../utils/route_name.dart';
import '../core/controller/marketPlaceControler/marketPlaceController.dart';
import '../core/controller/matrimonyController/matrimonyProfileController.dart';
import '../matrimonial/widgets/matrimonial_dropdown.dart';

class SellProductScreen extends StatefulWidget {

  SellProductScreen({
    super.key
  });

  @override
  State<SellProductScreen> createState() =>
      _SellProductScreenState();
}

class _SellProductScreenState extends State<SellProductScreen> {

  String? selectedUnit;

  final List<String> unitList = [
    "kg",
    "pieces",
    "liters",
    "grams",
    "pack",
    "sq.ft",
    "sq.mt",
    "acres",
    "package",
  ];



  SubscriptionController subscriptionController=Get.put(SubscriptionController());
  final MarketplaceController marketplaceController =
  Get.put(MarketplaceController());
  MatrimonyProfileController mController=Get.put(MatrimonyProfileController());

  final TextEditingController nameController =
  TextEditingController();

  final TextEditingController priceController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final TextEditingController locationController =
  TextEditingController();

  final ImagePicker picker = ImagePicker();

  List<File> images = [];

  File? productVideo;

  int videoDuration = 0;

  /// Replace with API value
  bool isSubscribed = false;

  String? selectedCategoryId;
  String? selectedSubCategoryId;



  Future<void> pickImages() async {
    final List<XFile> picked =
    await picker.pickMultiImage();

    if (picked.isNotEmpty) {
      setState(() {
        images.addAll(
          picked
              .map(
                (e) => File(e.path),
          )
              .toList(),
        );

        if (images.length > 5) {
          images = images.take(5).toList();
        }
      });
    }
  }

  Future<void> pickVideo() async {
    final XFile? pickedVideo =
    await picker.pickVideo(
      source: ImageSource.gallery,
    );

    if (pickedVideo == null) return;

    final controller =
    VideoPlayerController.file(
      File(pickedVideo.path),
    );

    await controller.initialize();

    int duration =
        controller.value.duration.inSeconds;

    controller.dispose();

    int allowedDuration =
    isSubscribed ? 9 : 9;

    if (duration > allowedDuration) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            "Maximum allowed duration is $allowedDuration seconds",
          ),
        ),
      );

      return;
    }

    setState(() {
      productVideo =
          File(pickedVideo.path);

      videoDuration = duration;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xff121212),

      appBar: AppBar(
        backgroundColor:
        const Color(0xff121212),
        title:
         Text("sell_product".tr),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,
          children: [

             Text(
              "product_photos".tr,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
              onTap: pickImages,

              child: Container(
                height: 130,

                decoration: BoxDecoration(
                  color:
                  const Color(
                      0xff1E1F25),
                  borderRadius:
                  BorderRadius.circular(
                      18),
                  border: Border.all(
                    color: const Color(
                        0xffD4AF37),
                  ),
                ),

                child: images.isEmpty
                    ?  Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                    children: [

                      Icon(
                        Icons
                            .cloud_upload_outlined,
                        color: Color(
                            0xffD4AF37),
                        size: 40,
                      ),

                      SizedBox(
                          height: 10),

                      Text(
                        "upload_product_photos".tr,
                        style:
                        TextStyle(
                          color:
                          Colors.white70,
                        ),
                      ),
                    ],
                  ),
                )
                    : ListView.builder(
                  scrollDirection:
                  Axis.horizontal,
                  padding:
                  const EdgeInsets
                      .all(10),
                  itemCount:
                  images.length,
                  itemBuilder:
                      (_, index) {
                    return Stack(
                      children: [

                        Container(
                          margin:
                          const EdgeInsets.only(
                              right:
                              10),
                          width: 100,

                          child:
                          ClipRRect(
                            borderRadius:
                            BorderRadius.circular(
                                12),

                            child:
                            Image.file(
                              images[
                              index],
                              fit: BoxFit
                                  .cover,
                            ),
                          ),
                        ),

                        Positioned(
                          right: 5,
                          top: 5,

                          child:
                          GestureDetector(
                            onTap: () {
                              setState(
                                      () {
                                    images.removeAt(
                                        index);
                                  });
                            },

                            child:
                            const CircleAvatar(
                              radius:
                              12,
                              backgroundColor:
                              Colors
                                  .red,

                              child:
                              Icon(
                                Icons
                                    .close,
                                size:
                                14,
                                color:
                                Colors
                                    .white,
                              ),
                            ),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

             Text(
              "product_video".tr,
              style: TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 15),

            GestureDetector(
              onTap: pickVideo,

              child: Container(
                height: 130,

                decoration: BoxDecoration(
                  color:
                  const Color(
                      0xff1E1F25),
                  borderRadius:
                  BorderRadius.circular(
                      18),
                  border: Border.all(
                    color: const Color(
                        0xffD4AF37),
                  ),
                ),

                child: productVideo ==
                    null
                    ? Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment
                        .center,
                    children: [

                      const Icon(
                        Icons
                            .video_library_outlined,
                        color: Color(
                            0xffD4AF37),
                        size: 40,
                      ),

                      const SizedBox(
                          height:
                          10),

                      Text(
                        isSubscribed
                            ? "upload_product_video_max".tr
                            : "upload_product_video_max".tr,

                        style:
                        const TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ],
                  ),
                )
                    : Padding(
                  padding:
                  const EdgeInsets
                      .all(15),

                  child: Row(
                    children: [

                      const Icon(
                        Icons
                            .play_circle_fill,
                        color: Color(
                            0xffD4AF37),
                        size: 45,
                      ),

                      const SizedBox(
                          width:
                          15),

                      Expanded(
                        child:
                        Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                             Text(
                              "video_selected".tr,
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(
                                height:
                                5),

                            Text(
                              "$videoDuration seconds",
                              style:
                              const TextStyle(
                                color:
                                Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed:
                            () {
                          setState(
                                  () {
                                productVideo =
                                null;
                                videoDuration =
                                0;
                              });
                        },

                        icon:
                        const Icon(
                          Icons
                              .delete,
                          color:
                          Colors.red,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 25),

            buildDropdown(),
            const SizedBox(height: 20),
            buildSubDropdown(),
            const SizedBox(height: 20),
            buildUnitSection(),

            const SizedBox(height: 20),

            buildTextField(
              controller:
              nameController,
              label:
              "product_name".tr,
            ),

            const SizedBox(height: 20),

            buildTextField(
              controller:
              priceController,
              label: "price".tr,
              keyboardType:
              TextInputType.number,
            ),
            SizedBox(height: 20,),

            Obx(() {
              return MatrimonialDropdown(
                label: "select_state".tr,

                value: mController.selectedState.value.isEmpty
                    ? null
                    : mController.selectedState.value,

                items: mController.statesList,

                onChanged: (value) {

                  mController.selectedState.value = value ?? '';

                  mController.selectedCity.value = '';

                  mController.getCities(value ?? '');
                },
              );
            }),

            Obx(() {
              final cityValue =
              mController.citiesList.contains(
                mController.selectedCity.value,
              )
                  ? mController.selectedCity.value
                  : null;

              return MatrimonialDropdown(
                label: "select_city".tr,
                value: cityValue,
                items: mController.citiesList,
                onChanged: (value) {
                  mController.selectedCity.value = value ?? '';
                },
              );
            }),

            const SizedBox(height: 20),

            buildTextField(
              controller:
              locationController,
              label:
              "full_address".tr,
            ),

            const SizedBox(height: 20),

            buildTextField(
              controller:
              descriptionController,
              label:
              "description".tr,
              maxLines: 5,
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 56,

              child: ElevatedButton(
                  onPressed: () {



                    if (images.isEmpty) {
                      Utils.showError("Upload Product Images");
                      return;
                    }

                    if (productVideo == null) {
                      Utils.showError("Upload Product Video");
                      return;
                    }
                    if (selectedCategoryId == null) {
                      Utils.showError("Select Category");

                      return;
                    }
                    if (selectedSubCategoryId == null) {
                      Utils.showError("Select Sub Category");

                      return;
                    }
                    if (marketplaceController.unitController.text.isEmpty) {
                      Utils.showError("Please enter unit value");

                      return;
                    }
                    if (selectedUnit == null) {
                      Utils.showError("Select Unit");

                      return;
                    }

                    if (nameController.text.length == 0) {
                      Utils.showError("Enter Product Name");
                      return;
                    }
                    if (priceController.text.length == 0) {
                      Utils.showError("Enter Product Price");
                      return;
                    }
                    if (mController.selectedState.value.length == '' ||mController.selectedState.value.length == null) {
                      Utils.showError("Select State");
                      return;
                    }
                    if (mController.selectedCity.value.length == '' ||mController.selectedCity.value.length == null) {
                      Utils.showError("Select City");
                      return;
                    }
                    if (locationController.text.length == 0) {
                      Utils.showError("Enter Full Address");

                      return;
                    }
                    if (descriptionController.text.length <10) {
                      Utils.showError("Product description length must be more than 10 character");
                      return;
                    }

                    print("isSubscribed : ${subscriptionController.hasSubscription.value}");
                    if(subscriptionController.hasSubscription.value==true){
                      marketplaceController.sellProductApi(
                        unit: selectedUnit!,
                        state: mController.selectedState.value,
                        city: mController.selectedCity.value,
                        title: nameController.text,
                        description:
                        descriptionController.text,
                        price: priceController.text,
                        categoryId: selectedCategoryId!,
                        subCat: selectedSubCategoryId!,
                        location:
                        locationController.text,
                        images: images,
                        video: productVideo!,
                        videoDuration:
                        videoDuration,
                      );
                    }else{
                      Utils.showErrorPopupAndGoBack(context, "You don't have subscription. Please subscribe first", RouteName.subscriptionScreen);
                    }

                  },

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                      0xffD4AF37),
                ),

                child:  Text(
                  "post_product".tr,
                  style: TextStyle(
                    color:
                    Colors.black,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),

            ),
            SizedBox(height: 29),
          ],
        ),
      ),
    );
  }


  Widget buildDropdown() {
    return Container(
      padding:
      const EdgeInsets.symmetric(
          horizontal: 15),

      decoration: BoxDecoration(
        color:
        const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(15),
      ),

      child: Obx(
            () => Container(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          decoration: BoxDecoration(
            color: const Color(0xff1E1F25),
            borderRadius: BorderRadius.circular(15),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              dropdownColor: const Color(0xff1E1F25),
              isExpanded: true,
              value: selectedCategoryId,
              hint:  Text(
                "select_category".tr,
                style: TextStyle(color: Colors.white54),
              ),
              items: marketplaceController.categories.map((category) {
                return DropdownMenuItem<String>(
                  value: category.id,
                  child: Text(
                    category.name ?? "",
                    style: const TextStyle(
                      color: Colors.white,
                    ),
                  ),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  selectedCategoryId = value;

                  // Reset previous sub category
                  selectedSubCategoryId = null;

                  marketplaceController.subCategories.clear();

                  marketplaceController.getSubCategories(value!);
                });
              },
            ),
          ),
        ),
      )
    );
  }
  Widget buildSubDropdown() {
    return Container(
        padding:
        const EdgeInsets.symmetric(
            horizontal: 15),

        decoration: BoxDecoration(
          color:
          const Color(0xff1E1F25),
          borderRadius:
          BorderRadius.circular(15),
        ),

        child: Obx(
              () => Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: const Color(0xff1E1F25),
              borderRadius: BorderRadius.circular(15),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                dropdownColor: const Color(0xff1E1F25),
                isExpanded: true,
                value: marketplaceController.subCategories.any(
                        (e) => e.id == selectedSubCategoryId)
                    ? selectedSubCategoryId
                    : null,
                hint:  Text(
                  "select_sub_category".tr,
                  style: TextStyle(color: Colors.white54),
                ),
                items: marketplaceController.subCategories.map((category) {
                  return DropdownMenuItem<String>(
                    value: category.id,
                    child: Text(
                      category.name ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedSubCategoryId = value;
                  });
                },
              ),
            ),
          ),
        )
    );
  }
  Widget buildUnitSection() {
    return Row(
      children: [
        Expanded(
          flex: 2,
          child: TextField(
            controller: marketplaceController.unitController,
            keyboardType: const TextInputType.numberWithOptions(
              decimal: true,
            ),
            style: const TextStyle(
              color: Colors.white,
            ),
            decoration: InputDecoration(
              hintText: "enter_value".tr,
              hintStyle: const TextStyle(
                color: Colors.white54,
              ),
              filled: true,
              fillColor: const Color(0xff1E1F25),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 15,
                vertical: 16,
              ),
            ),
          ),
        ),
SizedBox(width: 12,),
        /// Unit Dropdown
        Expanded(
          flex: 3,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 15),
            decoration: BoxDecoration(
              color: const Color(0xff1E1F25),
              borderRadius: BorderRadius.circular(15),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                dropdownColor: const Color(0xff1E1F25),
                isExpanded: true,
                value: selectedUnit,
                hint:  Text(
                  "unit".tr,
                  style: TextStyle(
                    color: Colors.white54,
                  ),
                ),
                items: unitList.map((unit) {
                  return DropdownMenuItem(
                    value: unit,
                    child: Text(
                      unit,
                      style: const TextStyle(
                        color: Colors.white,
                      ),
                    ),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    selectedUnit = value;
                  });
                },
              ),
            ),
          ),
        ),



        /// Value Field

      ],
    );
  }

  Widget buildTextField({
    required TextEditingController
    controller,
    required String label,
    int maxLines = 1,
    TextInputType keyboardType =
        TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        labelText: label,

        labelStyle:
        const TextStyle(
          color: Colors.white60,
        ),

        filled: true,
        fillColor:
        const Color(
            0xff1E1F25),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(
              15),
          borderSide:
          BorderSide.none,
        ),
      ),
    );
  }
}