import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_dropdown.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../core/controller/matrimonyController/matrimonyProfileController.dart';



class CareerScreen extends StatefulWidget {
  const CareerScreen({super.key});

  @override
  State<CareerScreen> createState() =>
      _CareerScreenState();
}

class _CareerScreenState extends State<CareerScreen> {
  final _formKey = GlobalKey<FormState>();
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  String? selectedOccupation;
  String? selectedIncome;
  String? selectedExperience;
  String? selectedEmploymentType;
  String? selectedLocation;

  final companyController =
  TextEditingController();

  final designationController =
  TextEditingController();

  @override
  void dispose() {
    companyController.dispose();
    designationController.dispose();
    super.dispose();
  }

  bool _validateForm() {
    if (selectedOccupation == null) {
      _showMessage("Select occupation");
      return false;
    }

    if (controller.companyName.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Enter company name");
      return false;
    }

    if (controller.designation.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Enter designation");
      return false;
    }

    if (selectedIncome == null) {
      _showMessage(
          "Select annual income");
      return false;
    }

    if (controller.workLocation.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Enter Work Location");
      return false;
    }

    if (selectedExperience == null) {
      _showMessage(
          "Select experience");
      return false;
    }

    if (selectedEmploymentType == null) {
      _showMessage(
          "Select employment type");
      return false;
    }

    return true;
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context)
        .showSnackBar(
      SnackBar(
        content: Text(msg),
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
        centerTitle: true,
        title: const Text(
          "Career Details",
        ),
      ),

      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding:
            const EdgeInsets.all(20),
            child: Column(
              children: [

                MatrimonialStepHeader(
                  currentStep: 2,
                  totalSteps: 5,
                  title: "career_details".tr,
                  subtitle:
                  "tell_us_about_your_profession".tr,
                ),

                const SizedBox(height: 24),

                Container(
                  padding:
                  const EdgeInsets.all(20),
                  decoration:
                  BoxDecoration(
                    color:
                    AppColors.card,
                    borderRadius:
                    BorderRadius.circular(
                        24),
                    border: Border.all(
                      color: AppColors
                          .primaryGold
                          .withOpacity(
                          .10),
                    ),
                  ),
                  child: Column(
                    children: [

                      MatrimonialDropdown(
                        label:
                        "occupation".tr,
                        value:
                        selectedOccupation,
                        items: const [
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
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedOccupation =
                                value;
                          });
                        },
                      ),

                      MatrimonialTextField(
                        label:
                        "compnay_name".tr,
                        controller:
                        controller.companyName,
                      ),

                      MatrimonialTextField(
                        label:
                        "designation".tr,
                        controller:
                        controller.designation,
                      ),

                      MatrimonialDropdown(
                        label:
                        "annul_income".tr,
                        value:
                        selectedIncome,
                        items: const [
                          "Below 3 Lakh",
                          "3 - 5 Lakh",
                          "5 - 10 Lakh",
                          "10 - 15 Lakh",
                          "15 - 25 Lakh",
                          "25 - 50 Lakh",
                          "50 Lakh+",
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedIncome =
                                value;
                          });
                        },
                      ),

                      MatrimonialTextField(
                        label:
                        "work_location".tr,
                        controller:
                        controller.workLocation,
                      ),

                      MatrimonialDropdown(
                        label:
                        "work_experience".tr,
                        value:
                        selectedExperience,
                        items: const [
                          "Fresher",
                          "1-2 Years",
                          "3-5 Years",
                          "5-10 Years",
                          "10+ Years",
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedExperience =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "employment_type".tr,
                        value:
                        selectedEmploymentType,
                        items: const [
                          "Private",
                          "Government",
                          "Self Employed",
                          "Business",
                          "Freelancer",
                          "Student",
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedEmploymentType =
                                value;
                          });
                        },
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
                        child:  Text(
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
                          if (_validateForm()) {
                            controller.careerApi(context,selectedOccupation.toString(),selectedIncome.toString(),selectedExperience.toString(),selectedEmploymentType.toString());
                            // Navigate to
                            // PersonalityScreen()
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
                        child:  Text(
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
      ),
    );
  }
}