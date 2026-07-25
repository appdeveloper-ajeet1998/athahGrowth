import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'filterDropDown.dart';
import 'matrimonyFilterController.dart';



class MatrimonyFilterBottomSheet extends StatelessWidget {
  MatrimonyFilterBottomSheet({super.key});

  final MatrimonyFilterController controller =
  Get.put(MatrimonyFilterController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * .90,
      decoration: const BoxDecoration(
        color: Color(0xff121212),
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),
      child: Column(
        children: [
          const SizedBox(height: 15),

          Container(
            width: 60,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.white24,
              borderRadius: BorderRadius.circular(20),
            ),
          ),

          const SizedBox(height: 20),

           Text(
            "filter_profile".tr,
            style: TextStyle(
              color: Color(0xffD4AF37),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                children: [

                  ///---------------------------
                  /// STATE
                  ///---------------------------

                  Obx(() {
                    final list = controller.statesList.toList();
                    return FilterDropdown(
                      label: "select_state".tr,
                      selectedValue: controller.selectedState,
                      items: list,
                      onChanged: (value) {

                        controller.selectedState.value =
                            value ?? "";

                        controller.selectedCity.value = "";

                        controller.getCities(
                            value ?? "");

                      },
                    );
                  }),

                  ///---------------------------
                  /// CITY
                  ///---------------------------

                  Obx(() {
                    final list = controller.citiesList.toList();
                    return FilterDropdown(
                      label: "select_city".tr,
                      selectedValue: controller.selectedCity,
                      items: list,
                      onChanged: (value) {

                        controller.selectedCity.value =
                            value ?? "";

                      },
                    );
                  }),

                  /// Religion

                  FilterDropdown(
                    label: "religion".tr,
                    selectedValue:
                    controller.selectedReligion,
                    items: controller.religions,
                    onChanged: (value) {
                      controller.selectedReligion.value =
                          value ?? "";

                      print("Selected: ${controller.selectedReligion.value}");
                      print(controller.religions);
                    },
                  ),

                  /// Cast

                  FilterDropdown(
                    label: "cast".tr,
                    selectedValue:
                    controller.selectedCast,
                    items: controller.castList,
                    onChanged: (value) {
                      controller.selectedCast.value =
                          value ?? "";
                    },
                  ),

                  /// Marital Status

                  FilterDropdown(
                    label: "marital_status".tr,
                    selectedValue:
                    controller.selectedMaritalStatus,
                    items:
                    controller.maritalStatusList,
                    onChanged: (value) {
                      controller
                          .selectedMaritalStatus
                          .value = value ?? "";
                    },
                  ),

                  /// Education

                  FilterDropdown(
                    label: "education".tr,
                    selectedValue:
                    controller.selectedEducation,
                    items:
                    controller.educationList,
                    onChanged: (value) {
                      controller.selectedEducation
                          .value = value ?? "";
                    },
                  ),

                  /// Income

                  FilterDropdown(
                    label: "income".tr,
                    selectedValue:
                    controller.selectedIncome,
                    items: controller.incomeList,
                    onChanged: (value) {
                      controller.selectedIncome.value =
                          value ?? "";
                    },
                  ),

                  /// Hobby

                  FilterDropdown(
                    label: "hobbies".tr,
                    selectedValue:
                    controller.selectedHobby,
                    items:
                    controller.hobbiesList,
                    onChanged: (value) {
                      controller.selectedHobby.value =
                          value ?? "";
                    },
                  ),

                  /// Interest

                  FilterDropdown(
                    label: "interest".tr,
                    selectedValue:
                    controller.selectedInterest,
                    items:
                    controller.interestList,
                    onChanged: (value) {
                      controller.selectedInterest
                          .value = value ?? "";
                    },
                  ),

                  /// Occupation

                  FilterDropdown(
                    label: "occupation".tr,
                    selectedValue:
                    controller.selectedOccupation,
                    items:
                    controller.occupationList,
                    onChanged: (value) {
                      controller.selectedOccupation
                          .value = value ?? "";
                    },
                  ),

                  /// Employment

                  FilterDropdown(
                    label: "employment_type".tr,
                    selectedValue: controller
                        .selectedEmploymentType,
                    items:
                    controller.employmentTypeList,
                    onChanged: (value) {
                      controller
                          .selectedEmploymentType
                          .value = value ?? "";
                    },
                  ),

                  const SizedBox(height: 25),
                ],
              ),
            ),
          ),

          ///-----------------------------
          /// BUTTONS
          ///-----------------------------

          Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              color: Color(0xff181818),
              borderRadius: BorderRadius.vertical(
                top: Radius.circular(25),
              ),
            ),
            child: Row(
              children: [

                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(
                        color: Color(0xffD4AF37),
                      ),
                      minimumSize:
                      const Size.fromHeight(55),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {

                      controller.resetFilters();

                    },
                    child:  Text(
                      "reset".tr,
                      style: TextStyle(
                        color: Color(0xffD4AF37),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xffD4AF37),
                      foregroundColor: Colors.black,
                      minimumSize:
                      const Size.fromHeight(55),
                      shape: RoundedRectangleBorder(
                        borderRadius:
                        BorderRadius.circular(15),
                      ),
                    ),
                    onPressed: () {

                      controller.applyFilters();

                    },
                    child:  Text(
                      "apply".tr,
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}