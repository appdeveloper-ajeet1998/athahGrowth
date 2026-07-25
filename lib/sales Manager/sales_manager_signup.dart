import 'dart:io';

import 'package:athah_growth/sales%20Manager/salesManagerController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:image_picker/image_picker.dart';

class SalesManagerSignupScreen extends StatefulWidget {
  const SalesManagerSignupScreen({super.key});

  @override
  State<SalesManagerSignupScreen> createState() =>
      _SalesManagerSignupScreenState();
}

class _SalesManagerSignupScreenState
    extends State<SalesManagerSignupScreen> {
  SalesManagerController controller=Get.put(SalesManagerController());

  final TextEditingController fullNameController =
  TextEditingController();

  final TextEditingController mobileController =
  TextEditingController();

  final TextEditingController emailController =
  TextEditingController();

  final TextEditingController referralController =
  TextEditingController();

  final TextEditingController aadhaarController =
  TextEditingController();

  final TextEditingController panController =
  TextEditingController();

  final ImagePicker picker = ImagePicker();

  File? aadhaarFront;

  File? aadhaarBack;

  File? panImage;

  Future<void> pickImage(Function(File) onPick) async {
    final XFile? file =
    await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 70,
    );

    if (file != null) {
      onPick(File(file.path));

      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff121212),

        title:  Text(
          "become_a_sales_manager".tr,
          style: TextStyle(

            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            const Text(
              "Join Athah Growth as a Sales Manager and earn commission through referrals.",
              style: TextStyle(
                color: Colors.white70,
                height: 1.5,
              ),
            ),

            const SizedBox(height: 30),

            /// PERSONAL DETAILS

             Text(
              "personal_details".tr,
              style: TextStyle(
                color: Color(0xffD4AF37),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: fullNameController,
              label: "full_name".tr,
              icon: Icons.person,
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: mobileController,
              label: "mobile_number".tr,
              keyboardType: TextInputType.phone,
              icon: Icons.phone,
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: emailController,
              label: "email_address".tr,
              keyboardType:
              TextInputType.emailAddress,
              icon: Icons.email,
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: referralController,
              label: "refrral_code_optional".tr,
              icon: Icons.card_giftcard,
            ),

            const SizedBox(height: 35),

            /// AADHAAR SECTION

             Text(
              "adhaar_verification".tr,
              style: TextStyle(
                color: Color(0xffD4AF37),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: aadhaarController,
              label: "adhaar_number".tr,
              keyboardType: TextInputType.number,
              icon: Icons.credit_card,
            ),

            const SizedBox(height: 25),

             Text(
              "upload_adhar_front".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            buildUploadBox(

              title: "upload_adhar_front",

              image: aadhaarFront,

              onTap: () {
                pickImage(
                      (file) {
                    aadhaarFront = file;
                  },
                );
              },

              onRemove: () {
                setState(() {
                  aadhaarFront = null;
                });
              },
            ),

            const SizedBox(height: 25),

             Text(
              "upload_adhar_bck".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            buildUploadBox(

              title: "upload_adhar_bck".tr,

              image: aadhaarBack,

              onTap: () {
                pickImage(
                      (file) {
                    aadhaarBack = file;
                  },
                );
              },

              onRemove: () {
                setState(() {
                  aadhaarBack = null;
                });
              },
            ),

            const SizedBox(height: 30),

            /// PART 2 CONTINUES HERE
            ///
            /// PAN SECTION

             Text(
              "pan_verification".tr,
              style: TextStyle(
                color: Color(0xffD4AF37),
                fontWeight: FontWeight.bold,
                fontSize: 18,
              ),
            ),

            const SizedBox(height: 18),

            buildTextField(
              controller: panController,
              label: "PAN Number",
              icon: Icons.badge,
            ),

            const SizedBox(height: 25),

             Text(
              "upload_pan_card".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.w600,
              ),
            ),

            const SizedBox(height: 12),

            buildUploadBox(
              title: "upload_pan_card".tr,
              image: panImage,
              onTap: () {
                pickImage((file) {
                  panImage = file;
                });
              },
              onRemove: () {
                setState(() {
                  panImage = null;
                });
              },
            ),

            const SizedBox(height: 35),

            Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xff1E1F25),
                borderRadius: BorderRadius.circular(15),
              ),
              child:  Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.info_outline,
                    color: Color(0xffD4AF37),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      "your_kyc_doc".tr,
                      style: TextStyle(
                        color: Colors.white70,
                        height: 1.5,
                      ),
                    ),
                  )
                ],
              ),
            ),

            const SizedBox(height: 35),

            SizedBox(
              width: double.infinity,
              height: 58,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4AF37),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                ),
                onPressed: () {
                  if (fullNameController.text
                      .trim()
                      .isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter Full Name")),
                    );
                    return;
                  }

                  if (mobileController.text
                      .trim()
                      .isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter Mobile Number")),
                    );
                    return;
                  }

                  if (emailController.text
                      .trim()
                      .isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter Email")),
                    );
                    return;
                  }

                  if (aadhaarController.text
                      .trim()
                      .isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter Aadhaar Number")),
                    );
                    return;
                  }

                  if (aadhaarFront == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Upload Aadhaar Front")),
                    );
                    return;
                  }

                  if (aadhaarBack == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Upload Aadhaar Back")),
                    );
                    return;
                  }

                  if (panController.text
                      .trim()
                      .isEmpty) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Enter PAN Number")),
                    );
                    return;
                  }

                  if (panImage == null) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text("Upload PAN Card")),
                    );
                    return;
                  }

                  controller.smSignup(fullNameController.text,mobileController.text,emailController.text,referralController.text,aadhaarController.text,aadhaarFront!,panController.text,panImage!);

                  /// API CALL HERE
                },
                child:  Text(
                  "register_as_sales_manager".tr,
                  style: TextStyle(
                    color: Colors.black,
                    fontWeight: FontWeight.bold,
                    fontSize: 17,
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

    required IconData icon,

    TextInputType keyboardType =
        TextInputType.text,

  }) {
    return TextField(

      controller: controller,

      keyboardType: keyboardType,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        prefixIcon: Icon(
          icon,
          color: const Color(0xffD4AF37),
        ),

        labelText: label,

        labelStyle: const TextStyle(
          color: Colors.white60,
        ),

        filled: true,

        fillColor: const Color(0xff1E1F25),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(18),
          borderSide: const BorderSide(
            color: Color(0xffD4AF37),
          ),
        ),
      ),
    );
  }

  Widget buildUploadBox({
    required String title,
    required File? image,
    required VoidCallback onTap,
    required VoidCallback onRemove,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 170,
        width: double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xff1E1F25),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: const Color(0xffD4AF37),
          ),
        ),
        child: image == null
            ? Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children:  [
            Icon(
              Icons.cloud_upload_outlined,
              color: Color(0xffD4AF37),
              size: 48,
            ),
            SizedBox(height: 12),
            Text(
              "tap_to_upload".tr,
              style: TextStyle(
                color: Colors.white70,
                fontSize: 16,
              ),
            ),
          ],
        )
            : Stack(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: Image.file(
                image,
                width: double.infinity,
                height: double.infinity,
                fit: BoxFit.cover,
              ),
            ),
            Positioned(
              right: 10,
              top: 10,
              child: InkWell(
                onTap: onRemove,
                child: const CircleAvatar(
                  radius: 16,
                  backgroundColor: Colors.red,
                  child: Icon(
                    Icons.close,
                    color: Colors.white,
                    size: 18,
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}