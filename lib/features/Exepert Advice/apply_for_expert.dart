import 'dart:io';

import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';
import 'package:video_player/video_player.dart';

import '../../utils/route_name.dart';
import '../../utils/utils.dart';
import '../core/controller/matrimonyController/matrimonyProfileController.dart';
import '../core/controller/subscriptionController/SubscriptionController.dart';
import '../matrimonial/widgets/matrimonial_dropdown.dart';

class BecomeExpertScreen extends StatefulWidget {
  const BecomeExpertScreen({super.key});

  @override
  State<BecomeExpertScreen> createState() => _BecomeExpertScreenState();
}

class _BecomeExpertScreenState extends State<BecomeExpertScreen> {
  MatrimonyProfileController mController=Get.put(MatrimonyProfileController());
  SubscriptionController subscriptionController=Get.put(SubscriptionController());


  final ImagePicker picker = ImagePicker();

  File? expertImage;
  File? introVideo;
  bool isSubscribed = false;
  int videoDuration = 0;

  final TextEditingController expertiseController = TextEditingController();

  final TextEditingController experienceController = TextEditingController();

  final TextEditingController feeController = TextEditingController();

  String? selectedCategoryId;
  AdviceController controller=Get.put(AdviceController());



  Future<void> pickImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        expertImage = File(image.path);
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
      introVideo =
          File(pickedVideo.path);

      videoDuration = duration;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        backgroundColor: const Color(0xff121212),
        title:  Text("become_expert".tr,style: TextStyle(color: Colors.white),),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(18),

              decoration: BoxDecoration(
                color: const Color(0xff1E1F25),
                borderRadius: BorderRadius.circular(18),
              ),

              child:  Column(
                children: [
                  Icon(
                    Icons.workspace_premium,
                    color: Color(0xffD4AF37),
                    size: 50,
                  ),

                  SizedBox(height: 12),

                  Text(
                    "apply_as_expert".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 6),

                  Text(
                    "share_your_expertise".tr,
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white60),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

             Text(
              "profile_image".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            GestureDetector(
              onTap: pickImage,
              child: Container(
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xffD4AF37),
                  ),
                ),
                child: expertImage == null
                    ?  Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.image_outlined,
                        color: Color(0xffD4AF37),
                        size: 40,
                      ),
                      SizedBox(height: 10),
                      Text(
                        "upload_profile_image".tr,
                        style: TextStyle(
                          color: Colors.white70,
                        ),
                      ),
                    ],
                  ),
                )
                    : ClipRRect(
                  borderRadius:
                  BorderRadius.circular(18),
                  child: Image.file(
                    expertImage!,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
             Text(
              "introduction_video".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            GestureDetector(
              onTap: pickVideo,
              child: Container(
                height: 130,
                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: const Color(0xffD4AF37),
                  ),
                ),
                child: introVideo == null
                    ? Center(
                  child: Column(
                    mainAxisAlignment:
                    MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.video_library_outlined,
                        color: Color(0xffD4AF37),
                        size: 40,
                      ),
                      const SizedBox(height: 10),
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
                  padding: const EdgeInsets.all(15),
                  child: Row(
                    children: [

                      const Icon(
                        Icons.play_circle_fill,
                        color: Color(0xffD4AF37),
                        size: 45,
                      ),

                      const SizedBox(width: 15),

                      Expanded(
                        child: Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,
                          crossAxisAlignment:
                          CrossAxisAlignment.start,
                          children: [

                             Text(
                              "video_selected".tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 5),

                            Text(
                              "$videoDuration sec",
                              style: const TextStyle(
                                color: Colors.white60,
                              ),
                            ),
                          ],
                        ),
                      ),

                      IconButton(
                        onPressed: () {
                          setState(() {
                            introVideo = null;
                            videoDuration = 0;
                          });
                        },
                        icon: const Icon(
                          Icons.delete,
                          color: Colors.red,
                        ),
                      )
                    ],
                  ),
                ),
              ),
            ),

            const SizedBox(height: 10),



             Text(
              "advice_category".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 15),

              decoration: BoxDecoration(
                color: const Color(0xff1E1F25),
                borderRadius: BorderRadius.circular(15),
              ),

                child: Obx(
                      () => Container(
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
                        items: controller.DropDownadviceCategory.map((category) {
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
                          });
                        },
                      ),
                    ),
                  ),
                )
            ),

            const SizedBox(height: 20),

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
              controller: controller.expertiseController,
              label: "expertise".tr,
              hint: "example".tr,
            ),

            const SizedBox(height: 20),

            buildTextField(
              controller: controller.experienceController,
              label: "experience_in_years".tr,
              keyboardType: TextInputType.number,
            ),

            const SizedBox(height: 20),

            buildTextField(
              controller: controller.feeController,
              label: "fee".tr,
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 20),
            TextField(
              controller: controller.descriptionController,
              maxLines: 5,
              keyboardType: TextInputType.text,

              style: const TextStyle(
                color: Colors.white,
              ),

              decoration: InputDecoration(
                labelText: "description",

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
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 56,

              child: ElevatedButton(
                onPressed: () {
                  if (expertImage == null) {
                   Utils.showError("Please upload profile image");
                    return;
                  }

                  if (introVideo == null) {
                    Utils.showError("Please upload introduction video");
                    return;
                  }
                  /// API Call Here
                  if (selectedCategoryId == null) {
                    Utils.showError("Select Category");
                    return;
                  }
                  if (mController.selectedState.value == '' || mController.selectedState.value==null) {
                    Utils.showError("Select State");
                    return;
                  }
                  if (mController.selectedCity.value == '' || mController.selectedCity.value==null) {
                    Utils.showError("Select City");
                    return;
                  }
                  if (controller.expertiseController.text.length == 0) {
                    Utils.showError("Enter Expertise Name");
                    return;
                  }
                  if (controller.experienceController.text.length == 0) {
                    Utils.showError("Enter Experience");
                    return;
                  }
                  if (controller.feeController.text.length == 0) {
                    Utils.showError("Enter Consultation Fee");
                    return;
                  }
                  if (controller.descriptionController.text.length == 0) {
                    Utils.showError("Enter description !");
                    return;
                  }
                  print("isSubscribed : ${subscriptionController.hasSubscription.value}");
                  if(subscriptionController.hasSubscription.value==true){
                    controller.applyExpertApi(mController.selectedState.value,mController.selectedCity.value,selectedCategoryId.toString(),introVideo!,expertImage!);
                  }else{
                    Utils.showErrorPopupAndGoBack(context, "You don't have subscription. Please subscribe first", RouteName.subscriptionScreen);
                  }
                },

                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4AF37),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                ),

                child:  Text(
                  "submit_application".tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        labelText: label,
        hintText: hint,

        hintStyle: const TextStyle(color: Colors.white38),

        labelStyle: const TextStyle(color: Colors.white60),

        filled: true,
        fillColor: const Color(0xff1E1F25),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
