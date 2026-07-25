import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:athah_growth/features/core/controller/subscriptionController/SubscriptionController.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;

import '../core/controller/matrimonyController/matrimonyProfileController.dart';
import '../matrimonial/widgets/matrimonial_dropdown.dart';

class AddJobScreen extends StatefulWidget {
  const AddJobScreen({super.key});

  @override
  State<AddJobScreen> createState() =>
      _AddJobScreenState();
}

class _AddJobScreenState
    extends State<AddJobScreen> {
  MatrimonyProfileController mController=Get.put(MatrimonyProfileController());


  JobController controller=Get.put(JobController());
  SubscriptionController subscriptionController=Get.put(SubscriptionController());

  final TextEditingController
  titleController =
  TextEditingController();

  final TextEditingController
  descriptionController =
  TextEditingController();

  final TextEditingController
  locationController =
  TextEditingController();

  final TextEditingController
  salaryMinController =
  TextEditingController();

  final TextEditingController
  salaryMaxController =
  TextEditingController();

  final TextEditingController
  experienceController =
  TextEditingController();

  final TextEditingController
  skillController =
  TextEditingController();

  String? selectedCategoryId;



  final List<String> skills = [];
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    mController.StateApi();
  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xff121212),

      appBar: AppBar(
        backgroundColor:
        const Color(0xff121212),
        iconTheme: IconThemeData(color: Colors.white),
        elevation: 0,
        title:  Text(
          "add_job".tr,
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

             Text(
              "post_job".tr,
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 25),

            /// Job Title

            buildTextField(
              controller:
              titleController,
              label: "job_title".tr,
            ),

            const SizedBox(height: 20),

            /// Description

            buildTextField(
              controller:
              descriptionController,
              label:
              "job_description".tr,
              maxLines: 5,
            ),

            const SizedBox(height: 20),

            /// Category

             Text(
              "category".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Obx(
                  () => Container(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<String>(
                    dropdownColor: const Color(0xff1E1F25),
                    isExpanded: true,
                    value: selectedCategoryId,
                    hint:  Text(
                      "select_category".tr,
                      style: TextStyle(color: Colors.white54),
                    ),
                    items: controller.DropDowncategories.map((category) {
                      return DropdownMenuItem<String>(
                        value: category.id,
                        child: Text(
                          category.name ?? "",
                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedCategoryId = value;
                      });
                    },
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            Obx(() {
              return MatrimonialDropdown(
                label: "select_state".tr,

                value: mController.selectedState.value.isEmpty
                    ? null
                    : mController.selectedState.value,

                items: mController.statesList,

                onChanged: (value) {

                  mController.selectedState.value = value ?? '';

                  mController.selectedCity.value = '';

                  mController.getCities(value ?? '');
                },
              );
            }),

            Obx(() {
              final cityValue =
              mController.citiesList.contains(
                mController.selectedCity.value,
              )
                  ? mController.selectedCity.value
                  : null;

              return MatrimonialDropdown(
                label: "select_city".tr,
                value: cityValue,
                items: mController.citiesList,
                onChanged: (value) {
                  mController.selectedCity.value = value ?? '';
                },
              );
            }),

            buildTextField(
              controller:
              locationController,
              label: "full_address".tr,
            ),

            const SizedBox(height: 20),

            Row(
              children: [

                Expanded(
                  child:
                  buildTextField(
                    controller:
                    salaryMinController,
                    label:
                    "min_salary".tr,
                    keyboardType:
                    TextInputType.number,
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child:
                  buildTextField(
                    controller:
                    salaryMaxController,
                    label:
                    "max_salary".tr,
                    keyboardType:
                    TextInputType.number,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            buildTextField(
              controller:
              experienceController,
              label:
              "experience_required".tr,
              keyboardType: TextInputType.number
            ),

            const SizedBox(height: 25),

            /// Skills

             Text(
              "skills".tr,
              style: TextStyle(
                color: Colors.white,
                fontWeight:
                FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            Row(
              children: [

                Expanded(
                  child: TextField(
                    controller:
                    skillController,

                    style:
                    const TextStyle(
                      color:
                      Colors.white,
                    ),

                    decoration:
                    InputDecoration(
                      hintText:
                      "add_skills".tr,

                      hintStyle:
                      const TextStyle(
                        color:
                        Colors.white54,
                      ),

                      filled: true,
                      fillColor:
                      const Color(
                        0xff1E1F25,
                      ),

                      border:
                      OutlineInputBorder(
                        borderRadius:
                        BorderRadius.circular(
                          15,
                        ),
                        borderSide:
                        BorderSide.none,
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 10),

                ElevatedButton(
                  onPressed: () {

                    if (skillController
                        .text
                        .trim()
                        .isNotEmpty) {

                      setState(() {

                        skills.add(
                          skillController.text
                              .trim(),
                        );

                        skillController
                            .clear();
                      });
                    }
                  },

                  style:
                  ElevatedButton.styleFrom(
                    backgroundColor:
                    const Color(
                      0xffD4AF37,
                    ),
                  ),

                  child:  Text(
                    "add".tr,
                    style: TextStyle(
                      color:
                      Colors.black,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 15),

            Wrap(
              spacing: 10,
              runSpacing: 10,

              children:
              skills.map((skill) {

                return Chip(
                  label: Text(skill),

                  backgroundColor:
                  const Color(
                    0xffD4AF37,
                  ),

                  deleteIcon:
                  const Icon(
                    Icons.close,
                    size: 18,
                  ),

                  onDeleted: () {
                    setState(() {
                      skills.remove(
                          skill);
                    });
                  },
                );
              }).toList(),
            ),

            const SizedBox(height: 40),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () {
                  if(titleController.text.isEmpty){
                    Utils.showError("Enter title");
                    return;
                  }

                  if(descriptionController.text.isEmpty){
                    Utils.showError("Enter description");
                    return;
                  }
                  if(selectedCategoryId ==null){
                    Utils.showError("Select Category");
                    return;
                  } if(mController.selectedState.value =='' || mController.selectedState.value == null){
                    Utils.showError("Select State");
                    return;
                  }
                  if(mController.selectedCity.value =='' || mController.selectedState.value == null){
                    Utils.showError("Select City");
                    return;
                  }

                  if(locationController.text.isEmpty){
                    Utils.showError("Enter Full Address");
                    return;
                  }
                  if(salaryMinController.text.isEmpty){
                    Utils.showError("Enter Minimum Salary");
                    return;
                  }
                  if(descriptionController.text.isEmpty){
                    Utils.showError("Enter Maximum Salary");
                    return;
                  }
                  if(experienceController.text.isEmpty){
                    Utils.showError("Enter work experience");
                    return;
                  }
                  if(skills.isEmpty){
                    Utils.showError("Select Skill");
                    return;
                  }
                  print("isSubscribed : ${subscriptionController.hasSubscription.value}");
                  if(subscriptionController.hasSubscription.value==true){
                    controller.postJobApi(titleController.text,descriptionController.text,selectedCategoryId!,mController.selectedState.value,mController.selectedCity.value,locationController.text,salaryMinController
                        .text,salaryMaxController
                        .text,experienceController
                        .text,skills);
                  }else{
                    Utils.showErrorPopupAndGoBack(context, "You don't have subscription. Please subscribe first", RouteName.subscriptionScreen);
                  }

                  /// API CALL HERE
                },

                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                    0xffD4AF37,
                  ),

                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                      16,
                    ),
                  ),
                ),

                child:  Text(
                  "post_jobs".tr,
                  style: TextStyle(
                    color:
                    Colors.black,
                    fontWeight:
                    FontWeight.bold,
                    fontSize: 16,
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
    required TextEditingController
    controller,
    required String label,
    int maxLines = 1,
    TextInputType keyboardType =
        TextInputType.text,
  }) {
    return TextField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(
        labelText: label,

        labelStyle: const TextStyle(
          color: Colors.white60,
        ),

        filled: true,

        fillColor:
        const Color(0xff1E1F25),

        border: OutlineInputBorder(
          borderRadius:
          BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}