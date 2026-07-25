import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_dropdown.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_textfield.dart';
import 'package:flutter/material.dart';



class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() =>
      _EducationScreenState();
}

class _EducationScreenState
    extends State<EducationScreen> {

  final _formKey = GlobalKey<FormState>();

  String? selectedQualification;
  String? selectedDegree;

  final rollNumberController =
  TextEditingController();

  final collegeNameController =
  TextEditingController();

  final collegeAddressController =
  TextEditingController();

  final pinCodeController =
  TextEditingController();

  @override
  void dispose() {
    rollNumberController.dispose();
    collegeNameController.dispose();
    collegeAddressController.dispose();
    pinCodeController.dispose();
    super.dispose();
  }

  bool _validateForm() {

    if (selectedQualification == null) {
      _showMessage(
          "Please select qualification");
      return false;
    }

    if (selectedDegree == null) {
      _showMessage("Please select degree");
      return false;
    }

    if (rollNumberController.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Please enter roll number");
      return false;
    }

    if (collegeNameController.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Please enter college name");
      return false;
    }

    if (collegeAddressController.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Please enter address");
      return false;
    }

    if (pinCodeController.text
        .trim()
        .isEmpty) {
      _showMessage(
          "Please enter PIN code");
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
          "Education Details",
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
                  totalSteps: 6,
                  title:
                  "Education Details",
                  subtitle:
                  "Tell us about your education",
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
                        "Highest Qualification",
                        value:
                        selectedQualification,
                        items: const [
                          "10th",
                          "12th",
                          "Diploma",
                          "Graduate",
                          "Post Graduate",
                          "Doctorate",
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedQualification =
                                value;
                          });
                        },
                      ),

                      MatrimonialDropdown(
                        label: "Degree",
                        value:
                        selectedDegree,
                        items: const [
                          "B.Tech",
                          "BCA",
                          "BBA",
                          "BA",
                          "B.Com",
                          "M.Tech",
                          "MBA",
                          "MCA",
                          "PhD",
                        ],
                        onChanged:
                            (value) {
                          setState(() {
                            selectedDegree =
                                value;
                          });
                        },
                      ),

                      MatrimonialTextField(
                        label:
                        "Roll Number",
                        controller:
                        rollNumberController,
                      ),

                      MatrimonialTextField(
                        label:
                        "College Name",
                        controller:
                        collegeNameController,
                      ),

                      MatrimonialTextField(
                        label:
                        "College Address",
                        controller:
                        collegeAddressController,
                      ),

                      MatrimonialTextField(
                        label: "PIN Code",
                        controller:
                        pinCodeController,
                        keyboardType:
                        TextInputType.number,
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                Row(
                  children: [

                    Expanded(
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.pop(
                              context);
                        },
                        style:
                        OutlinedButton
                            .styleFrom(
                          side:
                          BorderSide(
                            color: AppColors
                                .primaryGold,
                          ),
                          minimumSize:
                          const Size(
                              0, 58),
                        ),
                        child: const Text(
                          "Back",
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

                            // Navigate Career Screen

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
                        child: const Text(
                          "Continue",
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