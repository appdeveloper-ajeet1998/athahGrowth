import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'expertFilter.dart';
import 'expert_details_screen.dart';

class ExpertCategoriesScreen extends StatefulWidget {
  const ExpertCategoriesScreen({super.key});

  @override
  State<ExpertCategoriesScreen> createState() => _ExpertCategoriesScreenState();

}

class _ExpertCategoriesScreenState extends State<ExpertCategoriesScreen> {

  AdviceController controller=Get.put(AdviceController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:
      const Color(0xff121212),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding:
              const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [
                   Text(
                    "expert_advice".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 18),

                  Row(
                    children: [

                      Expanded(
                        child: Container(
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xff1E1F25),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: TextField(
                            controller: controller.searchController,
                            onChanged: controller.searchExperts,
                            textAlignVertical: TextAlignVertical.center,
                            style: const TextStyle(
                              color: Colors.white,
                            ),
                            decoration:  InputDecoration(
                              border: InputBorder.none,
                              prefixIcon: Icon(
                                Icons.search,
                                color: Colors.white54,
                              ),
                              hintText: "search_expert".tr,
                              hintStyle: TextStyle(
                                color: Colors.white54,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 10),

                      GestureDetector(
                        onTap: () {

                          Get.bottomSheet(
                            Expertfilter(),
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                          );
                        },
                        child: Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: const Color(0xff1E1F25),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: const Icon(
                            Icons.tune_rounded,
                            color: Color(0xffD4AF37),
                          ),
                        ),
                      ),

                    ],
                  ),

                ],
              ),
            ),

            Obx(() {
              print(
                  "OBX REBUILD => ${controller.selectedCategoryId.value}");

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.adviceCategory.length,
                    itemBuilder: (context, index) {
                      final category = controller.adviceCategory[index];

                      final isSelected =
                          controller.selectedCategoryId.value ==
                              category.id;

                      return GestureDetector(

                        onTap: () {
                          controller.selectCategory(
                              category.id ?? '');

                          print(
                            "Selected = ${controller.selectedCategoryId.value}",
                          );

                          // controller.getProductsByCategory(
                          //     category.id ?? '');
                        },
                        child: Container(
                          margin: const EdgeInsets.only(right: 10),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 18,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected
                                ? const Color(0xFFD4AF37)
                                : const Color(0xff1E1F25),
                            borderRadius: BorderRadius.circular(25),
                          ),
                          child: Text(
                            category.name ?? '',
                            style: TextStyle(
                              color: isSelected
                                  ? Colors.black
                                  : Colors.white,
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
              );
            },
            ),
            SizedBox(height: 20,),
            Expanded(
              child: Obx((){

                return RefreshIndicator(
                  onRefresh: () async {
                    controller. adviceExpert(controller.selectedCategoryId.value,"","","","");

                  },
                  child: controller.isExpertLoading.value
                    ?  const Center(
                    child: CircularProgressIndicator(),
                  )
                  : controller.expertData.isEmpty
                    ? LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: constraints.maxHeight,
                          child:  Center(
                            child: Text(
                              "no_expert_found".tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  )
                 : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: controller.expertData.length,
                    itemBuilder: (context, index) {
                      var expert = controller.expertData[index];

                      return Container(
                        margin: const EdgeInsets.only(bottom: 18),
                        decoration: BoxDecoration(
                          color: const Color(0xff1E1F25),
                          borderRadius: BorderRadius.circular(24),
                        ),
                        child: Column(
                          children: [

                            Padding(
                              padding: const EdgeInsets.all(16),
                              child: Row(
                                children: [

                                  CircleAvatar(
                                    radius: 36,
                                    backgroundImage:
                                    NetworkImage(
                                        expert.image != null ? expert.image.toString()
                                            :
                                        "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
                                    )
                                  ),

                                  const SizedBox(width: 15),

                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                      CrossAxisAlignment.start,
                                      children: [

                                        Text(
                                          expert!.user!.fullName.toString(),
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontWeight:
                                            FontWeight.bold,
                                            fontSize: 18,
                                          ),
                                        ),

                                        const SizedBox(height: 5),

                                        Text(
                                          expert.expertise.toString(),
                                          style: const TextStyle(
                                            color: Colors.white70,
                                          ),
                                        ),

                                        const SizedBox(height: 10),

                                        Row(
                                          children: [

                                            const Icon(
                                              Icons.work_outline,
                                              color: Colors.grey,
                                              size: 16,
                                            ),

                                            const SizedBox(width: 4),

                                            Text(
                                              expert.experienceYears.toString()+" Years",
                                              style:
                                              const TextStyle(
                                                color:
                                                Colors.white60,
                                              ),
                                            ),
                                          ],
                                        ),

                                        const SizedBox(height: 6),

                                        Row(
                                          children: [

                                            Text(
                                              "₹"+expert.consultationFee!,
                                              style: const TextStyle(
                                                color: Color(0xffD4AF37),
                                                fontWeight:
                                                FontWeight.bold,
                                                fontSize: 18,
                                              ),
                                            ),

                                            const Text(
                                              "/session",
                                              style: TextStyle(
                                                color: Colors.white54,
                                                fontSize: 14,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),


                                ],
                              ),
                            ),

                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(14),
                              child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor:
                                  const Color(0xffD4AF37),
                                  foregroundColor:
                                  Colors.black,
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) =>
                                          ExpertDetailsScreen(
                                            expert: expert,
                                          ),
                                    ),
                                  );
                                },
                                child:  Text(
                                  "view_details".tr,
                                ),
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                );

              }),
            )
            /*Obx(() {


              if (controller.adviceCategory.isEmpty) {
                return const Center(
                  child: Text(
                    "No Categories Found",
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              }
              return ListView.builder(
                padding:
                const EdgeInsets.all(20),
                itemCount: controller.adviceCategory.length,
                itemBuilder: (_, index) {
                  final category =
                  controller.adviceCategory[index];

                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ExpertsListScreen(
                                categoryName:
                                category.name.toString(),
                                categoryId: category.id.toString(),
                              ),
                        ),
                      );
                    },

                    child: Container(
                      margin:
                      const EdgeInsets.only(
                          bottom: 16),
                      padding:
                      const EdgeInsets.all(
                          18),
                      decoration:
                      BoxDecoration(
                        color:
                        const Color(
                            0xff1E1F25),
                        borderRadius:
                        BorderRadius.circular(
                            20),
                      ),

                      child: Row(
                        children: [

                          CircleAvatar(
                            radius: 28,
                            backgroundColor:
                            const Color(
                              0xffD4AF37,
                            ),

                            child: Icon(
                              category.icon ?? Icons.gavel_rounded,
                              color:
                              Colors.black,
                            ),
                          ),

                          const SizedBox(
                              width: 15),

                          Expanded(
                            child: Column(
                              crossAxisAlignment:
                              CrossAxisAlignment
                                  .start,
                              children: [

                                Text(
                                 category.name.toString(),
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize:
                                    18,
                                  ),
                                ),

                                const SizedBox(
                                    height:
                                    4),

                                Text(
                                  category.module.toString(),
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white60,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          const Icon(
                            Icons.arrow_forward_ios,
                            color:
                            Colors.white54,
                          ),
                        ],
                      ),
                    ),
                  );
                },
              );
            }
            ),*/
          ],
        ),
      )
    );
  }
}