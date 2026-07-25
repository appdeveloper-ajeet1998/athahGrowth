import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:athah_growth/features/core/model/category_wise_job_response/categoryWiseJobResponse.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'jobFilterBottomSheet.dart';

class CareerHome extends StatefulWidget {
  const CareerHome({super.key});

  @override
  State<CareerHome> createState() =>
      _CareerHomeState();
}

class _CareerHomeState
    extends State<CareerHome> {

  int selectedCategory = 0;

  JobController controller=Get.put(JobController());

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xff121212),

      body: SafeArea(
        child: Column(
          children: [

            /// HEADER
            Padding(
              padding:
              const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment.start,
                children: [

                   Text(
                    "find_dream_job".tr,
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
                            onChanged: controller.searchJobs,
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
                              hintText: "search_job".tr,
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
                            Jobfilterbottomsheet(),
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

            /// CATEGORY
            Obx(() {
              print(
                  "OBX REBUILD => ${controller.selectedCategoryId.value}");

              return Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: SizedBox(
                  height: 45,
                  child: ListView.builder(
                    scrollDirection: Axis.horizontal,
                    itemCount: controller.categories.length,
                    itemBuilder: (context, index) {
                      final category = controller.categories[index];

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

             SizedBox(height: 20),

            Expanded(
              child: Obx((){
                return RefreshIndicator(
                  onRefresh: () async {
                    controller.getJobsByCategory(controller.selectedCategoryId.value,"","","","");
                  },
                  child: controller.isProductLoading.value
                  ? const Center(
                    child: CircularProgressIndicator(),
                  )
                  : controller.jobList.isEmpty
                  ? LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: constraints.maxHeight,
                          child:  Center(
                            child: Text(
                              "no_job_found".tr,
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
                  : Expanded(
                    child: ListView.builder(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 20,
                      ),
                      itemCount: controller.jobList.length,
                      itemBuilder:
                          (context, index) {

                        final job =
                        controller.jobList[index];

                        return _jobCard(
                          job,
                        );
                      },
                    ),
                  ),
                );
              }),
            )

          ],
        ),
      ),
    );
  }

  Widget _jobCard(
      Jobs job) {

    return Container(
      margin:
      const EdgeInsets.only(
        bottom: 18,
      ),
      padding:
      const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(
          0xff1E1F25,
        ),
        borderRadius:
        BorderRadius.circular(
            22),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

        /*  if (job. == true)
            Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 12,
                vertical: 6,
              ),
              decoration:
              BoxDecoration(
                color:
                Colors.orange,
                borderRadius:
                BorderRadius
                    .circular(
                    20),
              ),
              child: const Text(
                "FEATURED",
                style: TextStyle(
                  color:
                  Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),*/

          const SizedBox(height: 12),

          Text(
            job.title.toString(),
            style:
            const TextStyle(
              color:
              Colors.white,
              fontSize: 20,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(
            job.employer!.fullName.toString(),
            style:
            const TextStyle(
              color:
              Colors.white70,
            ),
          ),

          const SizedBox(height: 12),

          Row(
            children: [

              const Icon(
                Icons.location_on,
                size: 16,
                color:
                Colors.grey,
              ),

              const SizedBox(
                  width: 5),

              Text(
                job.city.toString()+", "+job.state.toString(),
                style:
                const TextStyle(
                  color:
                  Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [

              const Icon(
                Icons.currency_rupee,
                size: 16,
                color:
                Colors.grey,
              ),
              SizedBox(width: 4,),
              Text(
                job.salaryMin.toString()+" - "+job.salaryMax.toString(),
                style:
                const TextStyle(
                  color:
                  Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Row(
            children: [

              const Icon(
                Icons.work,
                size: 16,
                color:
                Colors.grey,
              ),
              SizedBox(width: 4,),

              Text(
                job.experienceRequired.toString()+"Years",
                style:
                const TextStyle(
                  color:
                  Colors.white70,
                ),
              ),
            ],
          ),

          const SizedBox(height: 15),

          Wrap(
            spacing: 8,
            children:
            (job.skills
            as List)
                .map(
                  (e) =>
                  Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal:
                      10,
                      vertical:
                      6,
                    ),
                    decoration:
                    BoxDecoration(
                      color:
                      Colors.black26,
                      borderRadius:
                      BorderRadius.circular(
                          20),
                    ),
                    child: Text(
                      e,
                      style:
                      const TextStyle(
                        color:
                        Colors.white,
                      ),
                    ),
                  ),
            )
                .toList(),
          ),

          const SizedBox(height: 18),

          Row(
            children: [

              Expanded(
                child:
                OutlinedButton.icon(
                  onPressed: () {
                    controller.saveJobApi(job.id.toString());
                  },
                  icon:
                  const Icon(
                    Icons.bookmark,
                  ),
                  label:
                   Expanded(
                     child: AutoSizeText(
                      "save".tr,
                       maxLines: 1,
                       minFontSize: 10,
                       maxFontSize: 13,
                                       ),
                   ),
                ),
              ),

              const SizedBox(
                  width: 8),

              Expanded(
                child:
                ElevatedButton(
                  onPressed: () {
                    Get.toNamed(RouteName.jobDetailScreenScreen,arguments: {"jobId":job.id.toString(),"from":"career"});

                  },
                  child:
                   Expanded(
                     child: AutoSizeText(
                      "details".tr,
                       minFontSize: 10,
                       maxFontSize: 13,
                       maxLines: 1,
                                       ),
                   ),
                ),
              ),

              const SizedBox(
                  width: 8),

              Expanded(
                child:
                ElevatedButton(
                  onPressed: () {
                    controller.JobApplyApi(job.id.toString());
                    // Apply Job
                  },
                  style:
                  ElevatedButton
                      .styleFrom(
                    backgroundColor:
                    const Color(
                        0xffD4AF37),
                    foregroundColor:
                    Colors.black,
                  ),
                  child:
                   Expanded(
                     child: AutoSizeText(
                      "apply".tr,
                       minFontSize: 10,
                       maxFontSize: 13,
                       maxLines: 1,
                                       ),
                   ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}