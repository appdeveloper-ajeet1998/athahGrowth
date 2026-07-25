import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_date_picker.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_dropdown.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_textfield.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';



class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() =>
      _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState
    extends State<PersonalDetailsScreen> {
  final _formKey = GlobalKey<FormState>();
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  final TextEditingController nameController =
  TextEditingController();

  String dob = "";

  String? selectedGender;
  String? selectedReligion;
  String? selectedCommunity;
  String? selectedMotherTongue;
  String? selectedHeight;
  String? selectedMaritalStatus;
  String? selectedProfileCreatedFor;
  String? selectedCountry;
  String? selectedCity;
  String? selectedQualification;
  String? selectedDegree;

  @override
  void dispose() {
    nameController.dispose();
    super.dispose();
  }

  Future<void> _selectDate() async {
    final DateTime? picked =
    await showDatePicker(
      context: context,
      initialDate: DateTime(2000),
      firstDate: DateTime(1950),
      lastDate: DateTime.now(),
    );

    if (picked != null) {
      setState(() {
        dob =
        "${picked.year}-${picked.month}-${picked.day}";
      });
    }
  }

  bool _validateForm() {
    if (controller.fullName.text.trim().isEmpty) {
      _showMessage("Please enter full name");
      return false;
    }

    if (selectedGender == null) {
      _showMessage("Please select gender");
      return false;
    }

    if (dob.isEmpty) {
      _showMessage("Please select date of birth");
      return false;
    }

    if (selectedReligion == null) {
      _showMessage("Please select religion");
      return false;
    }

    if (selectedCommunity == null) {
      _showMessage("Please select community");
      return false;
    }

    if (selectedMotherTongue == null) {
      _showMessage("Please select mother tongue");
      return false;
    }

    if (selectedHeight == null) {
      _showMessage("Please select height");
      return false;
    }

    if (selectedMaritalStatus == null) {
      _showMessage("Please select marital status");
      return false;
    }

    if (selectedProfileCreatedFor == null) {
      _showMessage(
          "Please select profile created for");
      return false;
    }

    if (controller.selectedState.value==null) {
      _showMessage("Please select State");
      return false;
    }

    if (controller.selectedCity.value==null) {
      _showMessage("Please select city");
      return false;

    }  if (selectedQualification == null) {
      _showMessage(
          "Please select highest qualification");
      return false;

  }  if (controller.degree.text.isEmpty) {
  _showMessage(
  "Please enter your degree");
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
        elevation: 0,
        centerTitle: true,
        title:  Text(
          "personal_details".tr,
          style: TextStyle(
            color: Colors.white,
          ),
        ),
      ),

      body: SafeArea(
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            padding:
            const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                MatrimonialStepHeader(
                  currentStep: 1,
                  totalSteps: 5,
                  title:
                  "personal_details".tr,
                  subtitle:
                  "tell_us_about_yourelf".tr,
                ),

                const SizedBox(height: 25),

                Container(
                  padding:
                  const EdgeInsets.all(
                      20),
                  decoration:
                  BoxDecoration(
                    color:
                    AppColors.card,
                    borderRadius:
                    BorderRadius
                        .circular(
                        24),
                    border:
                    Border.all(
                      color: AppColors
                          .primaryGold
                          .withOpacity(
                          .10),
                    ),
                  ),
                  child: Column(
                    children: [

                      MatrimonialTextField(
                        label:
                        "full_name".tr,
                        controller:
                        controller.fullName,
                      ),

                      MatrimonialDropdown(
                        label: "gender".tr,
                        value:
                        selectedGender,
                        items: const [
                          "male",
                          "female",
                          "other"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedGender =
                                value;
                          });
                        },
                      ),

                      MatrimonialDatePicker(
                        label:
                        "date_birth".tr,
                        value: dob,
                        onTap:
                        _selectDate,
                      ),

                      MatrimonialDropdown(
                        label:
                        "religion".tr,
                        value:
                        selectedReligion,
                        items: const [
                          "Hindu",
                          "Muslim",
                          "Christian",
                          "Sikh",
                          "Jain",
                          "Buddhist",
                          "Others"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedReligion =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "community".tr,
                        value:
                        selectedCommunity,
                        items: const [
                          "General",
                          "OBC",
                          "SC",
                          "ST",
                          "Others"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedCommunity =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "mother_tongue".tr,
                        value:
                        selectedMotherTongue,
                        items: const [
                          "Hindi",
                          "English",
                          "Marathi",
                          "Gujarati",
                          "Punjabi",
                          "Tamil",
                          "Telugu",
                          "Kannada"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedMotherTongue =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "height".tr,
                        value:
                        selectedHeight,
                        items: const [
                          "4'10\"",
                          "5'0\"",
                          "5'2\"",
                          "5'4\"",
                          "5'6\"",
                          "5'8\"",
                          "5'10\"",
                          "6'0\"",
                          "6'2\""
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedHeight =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "marital_status".tr,
                        value:
                        selectedMaritalStatus,
                        items: const [
                          "never_married",
                          "Divorced",
                          "Widowed",
                          "Separated"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedMaritalStatus =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label:
                        "profile_created_for".tr,
                        value:
                        selectedProfileCreatedFor,
                        items: const [
                          "self",
                          "Son",
                          "Daughter",
                          "Brother",
                          "Sister",
                          "Relative",
                          "Friend"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedProfileCreatedFor =
                                value;
                          });
                        },
                      ),

                      Obx(() {
                        return MatrimonialDropdown(
                          label: "select_state".tr,

                          value: controller.selectedState.value.isEmpty
                              ? null
                              : controller.selectedState.value,

                          items: controller.statesList,

                          onChanged: (value) {

                            controller.selectedState.value = value ?? '';

                            controller.selectedCity.value = '';

                            controller.getCities(value ?? '');
                          },
                        );
                      }),

                      Obx(() {
                        final cityValue =
                        controller.citiesList.contains(
                          controller.selectedCity.value,
                        )
                            ? controller.selectedCity.value
                            : null;

                        return MatrimonialDropdown(
                          label: "select_city".tr,
                          value: cityValue,
                          items: controller.citiesList,
                          onChanged: (value) {
                            controller.selectedCity.value = value ?? '';
                          },
                        );
                      }),
                      MatrimonialDropdown(
                        label:
                        "highest_qualification".tr,
                        value:
                        selectedQualification,
                        items: const [
                          "10th",
                          "12th",
                          "Diploma",
                          "Graduate",
                          "Post Graduate",
                          "Doctorate",
                          "Others"
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedQualification =
                                value;
                          });
                        },
                      ),

                      MatrimonialTextField(
                        label:
                        "degree".tr,
                        controller:
                        controller.degree,
                      ),


                    ],
                  ),
                ),


                const SizedBox(height: 30),

                SizedBox(
                  width:
                  double.infinity,
                  height: 58,
                  child:
                  ElevatedButton(
                    onPressed: () {
                      if (_validateForm()) {

                        controller.personalDetailsApi(context, selectedGender!, dob, selectedReligion!, selectedCommunity!, selectedMotherTongue!, selectedHeight!, selectedMaritalStatus!, selectedProfileCreatedFor!, "", selectedQualification!);
                        // Navigate to Education Screen

                        // Navigator.push(
                        //   context,
                        //   MaterialPageRoute(
                        //     builder: (_) =>
                        //         const EducationScreen(),
                        //   ),
                        // );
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
                      shape:
                      RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(
                            18),
                      ),
                    ),
                    child:  Text(
                      "continue".tr,
                      style:
                      TextStyle(
                        fontSize:
                        16,
                        fontWeight:
                        FontWeight
                            .bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(
                    height: 30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}