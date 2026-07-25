import 'package:athah_growth/features/core/controller/jobController/jobFilterController.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../matrimonial/widgets/matrimonial_dropdown.dart';

class Jobfilterbottomsheet extends StatefulWidget {
  const Jobfilterbottomsheet({super.key});

  @override
  State<Jobfilterbottomsheet> createState() => _JobfilterbottomsheetState();
}

class _JobfilterbottomsheetState extends State<Jobfilterbottomsheet> {
  JobFilterController controller=Get.put(JobFilterController());

  @override
  Widget build(BuildContext context) {
    return Container(
      height: Get.height * .82,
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
            "filter_job".tr,
            style: TextStyle(
              color: Color(0xffD4AF37),
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 25),

          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(

                children: [

                  buildStateDropdown(),

                  const SizedBox(height: 18),

                  buildCityDropdown(),

                  const SizedBox(height: 18),

                  buildCategoryDropdown(),

                  const SizedBox(height: 20),

                  buildTextField(
                    controller: controller.experienceController,
                    label: "experience_in_years".tr,
                    keyboardType: TextInputType.number,
                  ),
                  const SizedBox(height: 25),

                  buildPriceSlider(),

                  // const SizedBox(height: 25),
                  //
                  // buildSort(),

                  const SizedBox(height: 35),

                ],

              ),
            ),
          ),

          buildBottomButtons(),

          const SizedBox(height: 20),

        ],
      ),
    );
  }

  Widget buildBottomButtons() {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Row(

        children: [

          Expanded(

            child: OutlinedButton(

              style: OutlinedButton.styleFrom(
                side: const BorderSide(
                  color: Color(0xffD4AF37),
                ),
                minimumSize: const Size.fromHeight(52),
              ),

              onPressed: () {

                controller.resetFilters();

              },

              child:  Text(
                "reset".tr,
                style: TextStyle(
                  color: Color(0xffD4AF37),
                ),
              ),

            ),

          ),

          const SizedBox(width: 15),

          Expanded(

            child: ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffD4AF37),
                minimumSize: const Size.fromHeight(52),
              ),

              onPressed: () {

                controller.applyFilters();

                Get.back();

              },

              child:  Text(
                "apply".tr,
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                ),
              ),

            ),

          ),

        ],

      ),
    );

  }

  Widget buildStateDropdown() {
    return Obx(() {
      return MatrimonialDropdown(
        label: "state".tr,
        value: controller.statesList.any(
                (e) => e.toString()== controller.selectedState.value)
            ? controller.selectedState.value
            : null,
        items: controller.statesList,
        onChanged: (value) {

          controller.selectedState.value = value ?? "";

          controller.selectedCity.value = "";

          controller.citiesList.clear();

          if (value != null && value.isNotEmpty) {
            controller.getCities(value);
          }
        },
      );
    });
  }
  Widget buildCityDropdown() {
    return Obx(() {
      return MatrimonialDropdown(
        label: "city".tr,
        value: controller.citiesList.any(
                (e) => e.toString() == controller.selectedCity.value)
            ? controller.selectedCity.value
            : null,
        items: controller.citiesList,
        onChanged: (value) {
          controller.selectedCity.value = value ?? "";
        },
      );
    });
  }


  Widget buildPriceSlider() {
    return Obx(() {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

           Text(
            "salary_range".tr,
            style: TextStyle(
              color: Color(0xffD4AF37),
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),

          const SizedBox(height: 12),

          RangeSlider(
            values: RangeValues(
              controller.minPrice.value,
              controller.maxPrice.value,
            ),
            min: 0,
            max: 10000000,
            activeColor: const Color(0xffD4AF37),
            inactiveColor: Colors.white24,
            labels: RangeLabels(
              "₹${controller.minPrice.value.round()}",
              "₹${controller.maxPrice.value.round()}",
            ),
            onChanged: (value) {

              controller.minPrice.value = value.start;

              controller.maxPrice.value = value.end;

            },
          ),

          Row(
            mainAxisAlignment:
            MainAxisAlignment.spaceBetween,
            children: [

              Text(
                "₹${controller.minPrice.value.round()}",
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),

              Text(
                "₹${controller.maxPrice.value.round()}",
                style: const TextStyle(
                  color: Colors.white,
                ),
              ),

            ],
          )

        ],
      );
    });
  }
  Widget buildSort() {
    return Obx(() {
      return DropdownButtonFormField<String>(

        value: controller.sortBy.value.isEmpty
            ? null
            : controller.sortBy.value,

        dropdownColor: const Color(0xff1E1F25),

        decoration: InputDecoration(

          filled: true,

          fillColor: const Color(0xff1E1F25),

          labelText: "Sort By",

          labelStyle: const TextStyle(
            color: Colors.white70,
          ),

          border: OutlineInputBorder(
            borderRadius:
            BorderRadius.circular(15),
          ),

        ),

        style: const TextStyle(
          color: Colors.white,
        ),

        items: const [

          DropdownMenuItem(
            value: "low_to_high",
            child: Text(
              "Price Low → High",
            ),
          ),

          DropdownMenuItem(
            value: "high_to_low",
            child: Text(
              "Price High → Low",
            ),
          ),

        ],

        onChanged: (value) {

          controller.sortBy.value =
              value ?? "";

        },

      );
    });
  }

  Widget buildCategoryDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Obx(
            () => DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            dropdownColor: const Color(0xff1E1F25),
            isExpanded: true,

            value: controller.categories.any(
                    (e) => e.id == controller.selectedCategory.value)
                ? controller.selectedCategory.value
                : null,

            hint:  Text(
              "select_category".tr,
              style: TextStyle(color: Colors.white54),
            ),

            items: controller.categories.map((category) {
              return DropdownMenuItem<String>(
                value: category.id,
                child: Text(
                  category.name ?? "",
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }).toList(),

            onChanged: (value) {
              controller.selectedCategory.value = value ?? "";
              /// reset previous sub category
              controller.selectedSubCategory.value = "";

            },
          ),
        ),
      ),
    );
  }

  Widget buildTextField({
    required TextEditingController controller,
    required String label,
    String? hint,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,

      style: const TextStyle(color: Colors.white),

      decoration: InputDecoration(
        labelText: label,
        hintText: hint,

        hintStyle: const TextStyle(color: Colors.white38),

        labelStyle: const TextStyle(color: Colors.white60),

        filled: true,
        fillColor: const Color(0xff1E1F25),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
