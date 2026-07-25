import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_dropdown.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_step_header.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';



class PersonalityLifestyleScreen extends StatefulWidget {
  const PersonalityLifestyleScreen({super.key});

  @override
  State<PersonalityLifestyleScreen> createState() =>
      _PersonalityLifestyleScreenState();
}

class _PersonalityLifestyleScreenState
    extends State<PersonalityLifestyleScreen> {
  final TextEditingController aboutController =
  TextEditingController();
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  String? selectedDiet;
  String? selectedSmoking;
  String? selectedDrinking;

  final List<String> selectedHobbies = [];
  final List<String> selectedInterests = [];
  final List<String> selectedLanguages = [];

  final hobbies = [
    "Reading",
    "Travelling",
    "Music",
    "Sports",
    "Cooking",
    "Photography",
    "Fitness",
    "Movies",
    "Gaming",
    "Dancing",
  ];

  final interests = [
    "Business",
    "Technology",
    "Fitness",
    "Movies",
    "Art",
    "Fashion",
    "Finance",
    "Spirituality",
  ];

  final languages = [
    "Hindi",
    "English",
    "Marathi",
    "Gujarati",
    "Punjabi",
    "Tamil",
    "Telugu",
    "Kannada",
  ];

  @override
  void dispose() {
    aboutController.dispose();
    super.dispose();
  }

  bool _validateForm() {
    if (controller.aboutMe.text.trim().isEmpty) {
      _showMessage("Please write about yourself");
      return false;
    }

    if (selectedDiet == null) {
      _showMessage("Please select diet preference");
      return false;
    }
    if (selectedHobbies.isEmpty) {
      _showMessage("Please select Hobbies");
      return false;
    }
    if (selectedInterests.isEmpty) {
      _showMessage("Please select Interest");
      return false;
    }
    if (selectedLanguages.isEmpty) {
      _showMessage("Please select Language");
      return false;
    }
    if (selectedSmoking == null) {
      _showMessage("Please select smoking preference");
      return false;
    }

    if (selectedDrinking == null) {
      _showMessage("Please select drinking preference");
      return false;
    }

    return true;
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg)),
    );
  }

  Widget buildChipSection({
    required String title,
    required List<String> options,
    required List<String> selected,
  }) {
    return Column(
      crossAxisAlignment:
      CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: options.map((item) {
            final isSelected =
            selected.contains(item);

            return FilterChip(
              selected: isSelected,

              label: Text(item),

              selectedColor:
              AppColors.primaryGold,

              checkmarkColor: Colors.black,

              backgroundColor:
              AppColors.card,

              labelStyle: TextStyle(
                color: isSelected
                    ? Colors.black
                    : Colors.white,
              ),

              onSelected: (value) {
                setState(() {
                  if (value) {
                    selected.add(item);
                  } else {
                    selected.remove(item);
                  }
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 22),
      ],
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
        title:  Text(
          "personality_and_lifestyle".tr,
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(20),
          child: Column(
            children: [

              MatrimonialStepHeader(
                currentStep: 3,
                totalSteps: 5,
                title:
                "personality_and_lifestyle".tr,
                subtitle:
                "tell_other_who_you_are".tr,
              ),

              const SizedBox(height: 24),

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
                  children: [

                    TextFormField(
                      controller:
                      controller.aboutMe,
                      maxLines: 5,
                      style:
                      const TextStyle(
                        color:
                        Colors.white,
                      ),
                      decoration:
                      InputDecoration(
                        hintText:
                        "write_about_yourself".tr,
                        hintStyle:
                        const TextStyle(
                          color:
                          Colors.grey,
                        ),
                        filled: true,
                        fillColor:
                        AppColors
                            .background,
                        border:
                        OutlineInputBorder(
                          borderRadius:
                          BorderRadius
                              .circular(
                              18),
                        ),
                      ),
                    ),

                    const SizedBox(
                        height: 25),

                    buildChipSection(
                      title: "hobbies".tr,
                      options: hobbies,
                      selected:
                      selectedHobbies,
                    ),

                    buildChipSection(
                      title: "interests".tr,
                      options:
                      interests,
                      selected:
                      selectedInterests,
                    ),

                    buildChipSection(
                      title:
                      "languages_known".tr,
                      options:
                      languages,
                      selected:
                      selectedLanguages,
                    ),

                    MatrimonialDropdown(
                      label:
                      "diet_preference".tr,
                      value:
                      selectedDiet,
                      items: const [
                        "Vegetarian",
                        "Non-Vegetarian",
                        "Eggetarian",
                        "Vegan",
                      ],
                      onChanged:
                          (value) {
                        setState(() {
                          selectedDiet =
                              value;
                        });
                      },
                    ),

                    MatrimonialDropdown(
                      label: "smoking".tr,
                      value:
                      selectedSmoking,
                      items: const [
                        "No",
                        "Occasionally",
                        "Yes",
                      ],
                      onChanged:
                          (value) {
                        setState(() {
                          selectedSmoking =
                              value;
                        });
                      },
                    ),

                    MatrimonialDropdown(
                      label: "drinking".tr,
                      value:
                      selectedDrinking,
                      items: const [
                        "No",
                        "Occasionally",
                        "Yes",
                      ],
                      onChanged:
                          (value) {
                        setState(() {
                          selectedDrinking =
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
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.pop(
                            context);
                      },
                      style:
                      OutlinedButton
                          .styleFrom(
                        side: BorderSide(
                          color: AppColors
                              .primaryGold,
                        ),
                        minimumSize:
                        const Size(
                            0, 58),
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
                         controller.personlityApi(context, selectedHobbies, selectedInterests, selectedLanguages, selectedDiet.toString(), selectedSmoking.toString(), selectedDrinking.toString());
                          // Navigate To
                          // PhotosScreen()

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
    );
  }
}