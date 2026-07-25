import 'dart:io';

import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';



class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() =>
      _VerificationScreenState();
}

class _VerificationScreenState
    extends State<VerificationScreen> {

  final ImagePicker _picker = ImagePicker();
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  File? aadhaarFront;
  File? aadhaarBack;
  File? panCard;
  File? passport;
  final List<File> galleryPhotos = [];

  Future<void> pickDocument(
      Function(File) callback) async {

    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      callback(File(image.path));
    }
  }

  Future<void> captureSelfie() async {

    final XFile? image =
    await _picker.pickImage(
      source: ImageSource.camera,
      imageQuality: 80,
    );


  }

  bool validateDocuments() {

    if (aadhaarFront == null) {
      _showMessage(
          "Upload Aadhaar Front");
      return false;
    }

    if (aadhaarBack == null) {
      _showMessage(
          "Upload Aadhaar Back");
      return false;
    }

    if (panCard == null) {
      _showMessage("Upload PAN Card");
      return false;
    }



    return true;
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Widget documentCard({
    required String title,
    required File? file,
    required VoidCallback onTap,
  }) {

    return InkWell(
      onTap: onTap,
      child: Container(
        height: 130,
        width: double.infinity,
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius:
          BorderRadius.circular(22),
          border: Border.all(
            color: AppColors.primaryGold
                .withOpacity(.15),
          ),
        ),
        child: file == null
            ? Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            const Icon(
              Icons.upload_file,
              color:
              AppColors.primaryGold,
              size: 35,
            ),

            const SizedBox(height: 10),

            Text(
             title,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ],
        )
            : ClipRRect(
          borderRadius:
          BorderRadius.circular(
              22),
          child: Image.file(
            file,
            fit: BoxFit.cover,
          ),
        ),
      ),
    );
  }

  Widget verificationStatusCard() {

    int completed = 0;

    if (aadhaarFront != null) completed++;
    if (aadhaarBack != null) completed++;
    if (panCard != null) completed++;

    return Container(
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Row(
        children: [

          CircleAvatar(
            radius: 22,
            backgroundColor:
            AppColors.primaryGold,
            child: Text(
              "$completed/4",
              style: const TextStyle(
                color: Colors.black,
                fontWeight:
                FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children:  [

                Text(
                  "verification_progress".tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),

                SizedBox(height: 4),

                Text(
                  "complete_all_document".tr,
                  style: TextStyle(
                    color:
                    Colors.white70,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      AppColors.background,

      appBar: AppBar(
        backgroundColor:
        AppColors.background,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title:  Text(
          "verification".tr,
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
                currentStep: 5,
                totalSteps: 5,
                title:
                "verification_center".tr,
                subtitle:
                "verify_your_profile".tr,
              ),

              const SizedBox(height: 24),

              verificationStatusCard(),

              const SizedBox(height: 24),

              documentCard(
                title:
                "aadhar_front".tr,
                file: aadhaarFront,
                onTap: () {
                  pickDocument(
                        (file) {
                      setState(() {
                        aadhaarFront =
                            file;
                      });
                    },
                  );
                },
              ),

              const SizedBox(height: 15),

              documentCard(
                title:
                "aadhar_back".tr,
                file: aadhaarBack,
                onTap: () {
                  pickDocument(
                        (file) {
                      setState(() {
                        aadhaarBack =
                            file;
                      });
                    },
                  );
                },
              ),

              const SizedBox(height: 15),

              documentCard(
                title: "pan_card".tr,
                file: panCard,
                onTap: () {
                  pickDocument(
                        (file) {
                      setState(() {
                        panCard = file;
                      });
                    },
                  );
                },
              ),

              const SizedBox(height: 15),

              documentCard(
                title:
                "passport_optional".tr,
                file: passport,
                onTap: () {
                  pickDocument(
                        (file) {
                      setState(() {
                        passport = file;
                      });
                    },
                  );
                },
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
                      Icons.verified_user,
                      color:
                      AppColors.primaryGold,
                    ),

                    SizedBox(width: 12),

                    Expanded(
                      child: Text(
                        "verified_profile".tr,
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

                        if (validateDocuments()) {

                          galleryPhotos.add(aadhaarFront!);
                          galleryPhotos.add(panCard!);
                          galleryPhotos.add(passport!);

                          controller.docvarificationApi(aadhaarFront, panCard, passport,galleryPhotos);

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
                        "submit_profile".tr,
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