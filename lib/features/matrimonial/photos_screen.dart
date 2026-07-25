import 'dart:io';
import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart';
import 'package:image_picker/image_picker.dart';



class PhotosScreen extends StatefulWidget {
  const PhotosScreen({super.key});

  @override
  State<PhotosScreen> createState() =>
      _PhotosScreenState();
}

class _PhotosScreenState extends State<PhotosScreen> {
  final ImagePicker _picker = ImagePicker();
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  File? profilePhoto;

  final List<File> galleryPhotos = [];

  Future<void> pickProfilePhoto() async {
    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        profilePhoto = File(image.path);
      });
    }
  }

  Future<void> pickGalleryPhoto() async {
    if (galleryPhotos.length >= 5) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
         SnackBar(
          content:
          Text("max_five_photos".tr),
        ),
      );
      return;
    }

    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      setState(() {
        galleryPhotos.add(
          File(image.path),
        );
      });
    }
  }

  bool validatePhotos() {
    if (profilePhoto == null) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              "Please upload profile photo"),
        ),
      );
      return false;
    }
    if (galleryPhotos.isEmpty ) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
              "Please upload additional photos"),
        ),
      );
      return false;
    }

    return true;
  }

  Widget uploadCard({
    required String title,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius:
          BorderRadius.circular(24),
          border: Border.all(
            color: AppColors.primaryGold
                .withOpacity(.15),
          ),
        ),
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children:  [
            Icon(
              Icons.add_a_photo,
              color: AppColors.primaryGold,
              size: 40,
            ),
            SizedBox(height: 12),
            Text(
              "upload_photos".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      AppColors.background,

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor:
        AppColors.background,
        centerTitle: true,
        title:  Text(
          "photos_and_gallery".tr,
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(20),
          child: Column(
            children: [

              MatrimonialStepHeader(
                currentStep: 4,
                totalSteps: 5,
                title: "photos_and_gallery".tr,
                subtitle:
                "add_photos_to_improve_visibility".tr,
              ),

              const SizedBox(height: 25),

              Container(
                padding:
                const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius:
                  BorderRadius.circular(
                      24),
                  border: Border.all(
                    color: AppColors
                        .primaryGold
                        .withOpacity(.10),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                     Text(
                      "profile_photo".tr,
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 18,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 15),

                    profilePhoto == null
                        ? uploadCard(
                      title:
                      "upload_profile_photo".tr,
                      onTap:
                      pickProfilePhoto,
                    )
                        : Stack(
                      children: [
                        ClipRRect(
                          borderRadius:
                          BorderRadius.circular(
                              24),
                          child:
                          Image.file(
                            profilePhoto!,
                            height:
                            250,
                            width: double
                                .infinity,
                            fit: BoxFit
                                .cover,
                          ),
                        ),

                        Positioned(
                          right: 10,
                          top: 10,
                          child:
                          CircleAvatar(
                            backgroundColor:
                            Colors
                                .red,
                            child:
                            IconButton(
                              icon:
                              const Icon(
                                Icons
                                    .delete,
                                color:
                                Colors.white,
                              ),
                              onPressed:
                                  () {
                                setState(
                                        () {
                                      profilePhoto =
                                      null;
                                    });
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 30),

                    Row(
                      mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                      children:  [
                        Text(
                          "additional_photos".tr,
                          style:
                          TextStyle(
                            color: Colors
                                .white,
                            fontSize:
                            18,
                            fontWeight:
                            FontWeight
                                .bold,
                          ),
                        ),
                        Text(
                          "max_five".tr,
                          style:
                          TextStyle(
                            color: AppColors
                                .primaryGold,
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 15),

                    GridView.builder(
                      shrinkWrap: true,
                      physics:
                      const NeverScrollableScrollPhysics(),
                      itemCount:
                      galleryPhotos.length +
                          1,
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                        3,
                        crossAxisSpacing:
                        10,
                        mainAxisSpacing:
                        10,
                      ),
                      itemBuilder:
                          (context, index) {

                        if (index ==
                            galleryPhotos
                                .length) {
                          return InkWell(
                            onTap:
                            pickGalleryPhoto,
                            child:
                            Container(
                              decoration:
                              BoxDecoration(
                                color:
                                AppColors.card,
                                borderRadius:
                                BorderRadius.circular(
                                    18),
                                border:
                                Border.all(
                                  color: AppColors
                                      .primaryGold
                                      .withOpacity(
                                      .20),
                                ),
                              ),
                              child:
                              const Icon(
                                Icons.add,
                                color: AppColors
                                    .primaryGold,
                                size: 35,
                              ),
                            ),
                          );
                        }

                        return Stack(
                          children: [
                            ClipRRect(
                              borderRadius:
                              BorderRadius.circular(
                                  18),
                              child:
                              Image.file(
                                galleryPhotos[
                                index],
                                fit: BoxFit
                                    .cover,
                                width: double
                                    .infinity,
                                height: double
                                    .infinity,
                              ),
                            ),

                            Positioned(
                              right: 4,
                              top: 4,
                              child:
                              GestureDetector(
                                onTap: () {
                                  setState(
                                          () {
                                        galleryPhotos.removeAt(
                                            index);
                                      });
                                },
                                child:
                                const CircleAvatar(
                                  radius:
                                  12,
                                  backgroundColor:
                                  Colors.red,
                                  child:
                                  Icon(
                                    Icons
                                        .close,
                                    color:
                                    Colors.white,
                                    size:
                                    14,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              Container(
                padding:
                const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: AppColors.card,
                  borderRadius:
                  BorderRadius.circular(
                      18),
                ),
                child: Row(
                  children:  [
                    Icon(
                      Icons.tips_and_updates,
                      color:
                      AppColors.primaryGold,
                    ),
                    SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        "profiles_thre_plus_photo".tr,
                        style: TextStyle(
                          color:
                          Colors.white70,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              Row(
                children: [

                  Expanded(
                    child:
                    OutlinedButton(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      style:
                      OutlinedButton
                          .styleFrom(
                        minimumSize:
                        const Size(
                            0, 58),
                        side:
                        BorderSide(
                          color: AppColors
                              .primaryGold,
                        ),
                      ),
                      child:
                       Text(
                        "back".tr,
                      ),
                    ),
                  ),

                  const SizedBox(
                      width: 15),

                  Expanded(
                    flex: 2,
                    child:
                    ElevatedButton(
                      onPressed: () {
                        if (validatePhotos()) {
                          controller.uploadPotosApi(profilePhoto!, galleryPhotos);


                          // Navigate To
                          // VerificationScreen()

                        }
                      },
                      style:
                      ElevatedButton
                          .styleFrom(
                        backgroundColor:
                        AppColors
                            .primaryGold,
                        foregroundColor:
                        Colors.black,
                        minimumSize:
                        const Size(
                            0, 58),
                      ),
                      child:
                       Text(
                        "continue".tr,
                        style:
                        TextStyle(
                          fontWeight:
                          FontWeight
                              .bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}