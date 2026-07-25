import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../core/controller/marketPlaceControler/marketPlaceFilterController.dart';
import '../matrimonial/widgets/matrimonial_dropdown.dart';

class MarketplaceFilterBottomSheet extends StatelessWidget {
  MarketplaceFilterBottomSheet({super.key});

  final MarketplaceFilterController controller =
  Get.put(MarketplaceFilterController());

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
            "filter_product".tr,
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

                  const SizedBox(height: 18),

                  buildSubDropdown(),

                  const SizedBox(height: 25),

                  buildPriceSlider(),

                  const SizedBox(height: 25),

                  buildSort(),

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
                "Apply".tr,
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
        label: "select_state".tr,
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
        label: "select_city".tr,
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
            "price_range".tr,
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
            max: 100000,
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

          labelText: "sort_by".tr,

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

        items:  [

          DropdownMenuItem(
            value: "price_asc",
            child: Text(
              "low_to_high".tr,
            ),
          ),

          DropdownMenuItem(
            value: "price_desc",
            child: Text(
              "high_to_low".tr,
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

              controller.subCategories.clear();

              if (value != null && value.isNotEmpty) {
                controller.getSubCategories(value);
              }
            },
          ),
        ),
      ),
    );
  }
  Widget buildSubDropdown() {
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

            value: controller.subCategories.any(
                    (e) => e.id == controller.selectedSubCategory.value)
                ? controller.selectedSubCategory.value
                : null,

            hint:  Text(
              "select_sub_category".tr,
              style: TextStyle(color: Colors.white54),
            ),

            items: controller.subCategories.map((subCategory) {
              return DropdownMenuItem<String>(
                value: subCategory.id,
                child: Text(
                  subCategory.name ?? "",
                  style: const TextStyle(color: Colors.white),
                ),
              );
            }).toList(),

            onChanged: (value) {
              controller.selectedSubCategory.value = value ?? "";
            },
          ),
        ),
      ),
    );
  }

}