import 'package:athah_growth/features/core/controller/profileController/profileController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class InvestmentRequestScreen extends StatefulWidget {
  const InvestmentRequestScreen({super.key});

  @override
  State<InvestmentRequestScreen> createState() =>
      _InvestmentRequestScreenState();
}

class _InvestmentRequestScreenState
    extends State<InvestmentRequestScreen> {

  final _formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();

  final mobileController = TextEditingController();

  final emailController = TextEditingController();

  final amountController = TextEditingController();

  final descriptionController =
  TextEditingController();

  ProfileController controller=Get.put(ProfileController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        centerTitle: true,
        iconTheme: const IconThemeData(
          color: Colors.white,
        ),
        title:  Text(
          "investment_consultation".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Form(

        key: _formKey,

        child: SingleChildScrollView(

          padding: const EdgeInsets.all(20),

          child: Column(

            crossAxisAlignment:
            CrossAxisAlignment.start,

            children: [

               Text(
                "want_to_invest".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 8),

               Text(
                "fill_the_details".tr,
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 30),

              buildField(
                controller: nameController,
                label: "full_name".tr,
                icon: Icons.person,
              ),

              const SizedBox(height: 18),

              buildField(
                controller: mobileController,
                label: "mobile_number".tr,
                keyboardType: TextInputType.phone,
                icon: Icons.phone,
              ),

              const SizedBox(height: 18),

              buildField(
                controller: emailController,
                label: "email_address".tr,
                keyboardType:
                TextInputType.emailAddress,
                icon: Icons.email,
              ),

              const SizedBox(height: 18),

              buildField(
                controller: amountController,
                label: "investment_amount".tr,
                keyboardType: TextInputType.number,
                icon: Icons.currency_rupee,
              ),

              const SizedBox(height: 18),

              buildField(
                controller:
                descriptionController,
                label: "description".tr,
                maxLines: 5,
                icon: Icons.description,
              ),

              const SizedBox(height: 35),

              SizedBox(

                width: double.infinity,

                height: 55,

                child: ElevatedButton(

                  onPressed: () {

                    if (_formKey.currentState!
                        .validate()) {

                      final request = {

                        "name":
                        nameController.text,

                        "mobile":
                        mobileController.text,

                        "email":
                        emailController.text,

                        "investmentAmount":
                        int.parse(
                          amountController.text,
                        ),

                        "description":
                        descriptionController.text,

                      };

                      print(request);



                      controller.investmentApi(nameController.text, mobileController.text, emailController.text, amountController.text, descriptionController.text);
                      // Call API

                    }

                  },

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(0xffD4AF37),
                    foregroundColor:
                    Colors.black,
                    shape:
                    RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(
                          15),
                    ),
                  ),

                  child:  Text(
                    "submit_request".tr,
                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),

                ),

              ),

            ],

          ),

        ),

      ),

    );

  }

  Widget buildField({

    required TextEditingController controller,

    required String label,

    required IconData icon,

    TextInputType keyboardType =
        TextInputType.text,

    int maxLines = 1,

  }) {

    return TextFormField(

      controller: controller,

      keyboardType: keyboardType,

      maxLines: maxLines,

      style: const TextStyle(
        color: Colors.white,
      ),

      validator: (value) {

        if (value == null ||
            value.trim().isEmpty) {

          return "please_enter".tr+"$label";

        }

        return null;

      },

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
          BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),

      ),

    );

  }

}