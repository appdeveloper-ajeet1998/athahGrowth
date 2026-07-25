import 'dart:io';

import 'package:athah_growth/features/core/controller/kycContoller/KYC%20Controller.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

class KycVerificationScreen extends StatefulWidget {
  const KycVerificationScreen({super.key});

  @override
  State<KycVerificationScreen> createState() => _KycVerificationScreenState();
}

class _KycVerificationScreenState extends State<KycVerificationScreen> {
  KycController controller = Get.put(KycController());

  final ImagePicker picker = ImagePicker();

  final TextEditingController numberController = TextEditingController();

  String? selectedDoc;

  File? frontImage;
  File? backImage;
  File? selfieImage;

  final List<String> documents = [
    "Aadhaar",
    "PAN",
    "Passport",
    "Birth Certificate",
  ];

  Future<void> pickImage(Function(File) onPicked) async {
    final XFile? file = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (file != null) {
      onPicked(File(file.path));
    }
  }

  String get documentLabel {
    switch (selectedDoc) {
      case "Aadhaar":
        return "Aadhaar Number";

      case "PAN":
        return "PAN Number";

      case "Passport":
        return "Passport Number";

      case "Birth Certificate":
        return "Certificate Number";

      default:
        return "Document Number";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff121212),
        iconTheme: IconThemeData(color: Colors.white),
        title:  Text("kyc_verification".tr,style: TextStyle(color: Colors.white),),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
             Text(
              "verify_your_identity".tr,
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 6),

             Text(
              "upload_any_gov_approved_doc".tr,
              style: TextStyle(color: Colors.white60),
            ),

            const SizedBox(height: 30),

            /// Dropdown
             Text(
              "document_type".tr,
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

              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  dropdownColor: const Color(0xff1E1F25),

                  isExpanded: true,

                  value: selectedDoc,

                  hint:  Text(
                    "select_document".tr,
                    style: TextStyle(color: Colors.white54),
                  ),

                  items: documents
                      .map(
                        (e) => DropdownMenuItem(
                          value: e,
                          child: Text(
                            e,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                      .toList(),

                  onChanged: (value) {
                    setState(() {
                      selectedDoc = value;
                    });
                  },
                ),
              ),
            ),

            const SizedBox(height: 25),

            TextField(
              controller: numberController,

              style: const TextStyle(color: Colors.white),

              decoration: InputDecoration(
                labelText: documentLabel,

                labelStyle: const TextStyle(color: Colors.white60),

                filled: true,

                fillColor: const Color(0xff1E1F25),

                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
              ),
            ),

            const SizedBox(height: 30),

            buildImagePicker("front_image".tr, frontImage, () {
              pickImage((file) {
                setState(() {
                  frontImage = file;
                });
              });
            }),

            const SizedBox(height: 20),

            buildImagePicker("back_image".tr, backImage, () {
              pickImage((file) {
                setState(() {
                  backImage = file;
                });
              });
            }),

            const SizedBox(height: 20),

            buildImagePicker("slfie".tr, selfieImage, () {
              pickImage((file) {
                setState(() {
                  selfieImage = file;
                });
              });
            }),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 56,

              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4AF37),

                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),

                onPressed: () {
                  if (selectedDoc == null ||
                      numberController.text.trim().isEmpty ||
                      frontImage == null ||
                      backImage == null ||
                      selfieImage == null) {
                    Utils.showError("Please fill all fields");

                    return;
                  }

                  if(selectedDoc=="Aadhaar"){
                    selectedDoc="aadhaar";
                  }else if(selectedDoc=="PAN"){
                    selectedDoc="pan";
                  }else if(selectedDoc=="Passport"){
                    selectedDoc="passport";
                  }else if(selectedDoc=="Birth Certificate"){
                    selectedDoc="birth_certificate";
                  }



                  /// Call API here

                  controller.submitKyc(
                    docType: selectedDoc!,
                    docNumber: numberController.text,
                    front: frontImage!,
                    back: backImage!,
                    selfie: selfieImage!,
                  );
                },

                child:  Text(
                  "submit_verification".tr,

                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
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

  Widget buildImagePicker(String title, File? image, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,

      child: Container(
        height: 150,

        decoration: BoxDecoration(
          color: const Color(0xff1E1F25),

          borderRadius: BorderRadius.circular(18),

          border: Border.all(color: const Color(0xffD4AF37)),
        ),

        child: image == null
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.upload,
                      color: Color(0xffD4AF37),
                      size: 40,
                    ),

                    const SizedBox(height: 10),

                    Text(
                      "Upload $title",
                      style: const TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              )
            : ClipRRect(
                borderRadius: BorderRadius.circular(18),

                child: Image.file(
                  image,
                  fit: BoxFit.cover,
                  width: double.infinity,
                ),
              ),
      ),
    );
  }
}
