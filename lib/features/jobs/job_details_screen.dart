import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:athah_growth/features/core/model/category_wise_job_response/categoryWiseJobResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class JobDetailsScreen extends StatefulWidget {


  const JobDetailsScreen({
    super.key,
  });

  @override
  State<JobDetailsScreen> createState() => _JobDetailsScreenState();
}

class _JobDetailsScreenState extends State<JobDetailsScreen> {
  JobController controller=Get.put(JobController());
  String from="";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    final args = Get.arguments;
    from=args["from"];

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.detailApi(args["jobId"]);
    });



  }

  @override
  Widget build(BuildContext context) {
    return Obx((){

      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );

      }

      if (controller.jobDetailsList.value==null) {
        return  Center(
          child: Text("no_detail_found".tr,style: TextStyle(color: Colors.white,fontSize: 20,fontStyle: FontStyle.normal),),
        );

      }

      final job = controller.jobDetailsList.value;
      return Scaffold(
        backgroundColor: const Color(0xff121212),
        bottomNavigationBar: Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Color(0xff1E1F25),
            ),
            child: SafeArea(
              child: ElevatedButton(
                onPressed: () {
                  if(from == "applied"){
                    Utils.showError("Already Applied !");
                  }else{
                    controller.JobApplyApi(job!.id.toString());
                  }

                  /// Apply Job API
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4AF37),
                  foregroundColor: Colors.black,
                  minimumSize: const Size(
                    double.infinity,
                    55,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(16),
                  ),
                ),
                child: Text(
                  from=="applied"?"applied".tr:"apply".tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            )
        ),

        body: CustomScrollView(
          slivers: [

            /// HEADER
            SliverAppBar(
              expandedHeight: 260,
              pinned: true,
              backgroundColor:
              const Color(0xff121212),

              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [

                    Container(
                      decoration:
                      const BoxDecoration(
                        gradient:
                        LinearGradient(
                          begin:
                          Alignment.topLeft,
                          end:
                          Alignment.bottomRight,
                          colors: [
                            Color(0xffD4AF37),
                            Color(0xff121212),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 30,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          /* if (job["featured"] ==
                            true)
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
                              BorderRadius.circular(
                                  20),
                            ),
                            child: const Text(
                              "FEATURED",
                              style:
                              TextStyle(
                                color:
                                Colors.white,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),*/

                          const SizedBox(
                              height: 12),

                          Text(
                            job?.title.toString() ??
                                "",
                            style:
                            const TextStyle(
                              color:
                              Colors.white,
                              fontSize: 28,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(
                              height: 8),

                          Text(
                          job!.employer!.fullName ??
                                "",
                            style:
                            const TextStyle(
                              color:
                              Colors.white70,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// BODY
            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    /// QUICK INFO
                    Row(
                      children: [

                        Expanded(
                          child: _infoCard(
                            Icons.location_on,
                            "location".tr,
                            job!.city.toString() +", "+job!.state.toString(),
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child: _infoCard(
                            Icons.work,
                            "experience".tr,
                            job.experienceRequired ??
                                "-",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 12),

                    Row(
                      children: [

                        Expanded(
                          child: _infoCard(
                            Icons.currency_rupee,
                            "salary".tr,
                            "₹${Utils.formatSalaryLPA(job.salaryMin!)} - ${Utils.formatSalaryLPA(job.salaryMax!)} LPA",
                          ),
                        ),

                        const SizedBox(
                            width: 12),

                        Expanded(
                          child: _infoCard(
                            Icons.people,
                            "vacancies".tr,
                            "${job.vacancyCount ?? 1}",
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(
                        height: 25),

                    /// DESCRIPTION
                     Text(
                      "job_description".tr,
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 12),

                    Text(
                     job.description ??
                          "",
                      style:
                      const TextStyle(
                        color:
                        Colors.white70,
                        height: 1.7,
                      ),
                    ),

                    const SizedBox(
                        height: 25),

                    /// SKILLS
                     Text(
                      "required_skill".tr,
                      style: TextStyle(
                        color:
                        Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                        height: 12),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children:
                      (job.skills
                      as List? ??
                          [])
                          .map(
                            (skill) =>
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                14,
                                vertical:
                                8,
                              ),
                              decoration:
                              BoxDecoration(
                                color:
                                const Color(
                                  0xff1E1F25,
                                ),
                                borderRadius:
                                BorderRadius.circular(
                                    20),
                              ),
                              child:
                              Text(
                                skill
                                    .toString(),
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

                    const SizedBox(
                        height: 25),

                    /// QUALIFICATION
                    if (job.qualification !=
                        null &&
                        job.qualification
                            .toString()
                            .isNotEmpty)
                      _sectionCard(
                        "Qualification",
                        job.qualification.toString(),
                      ),

                    /// CATEGORY
                    /*  if (widget.job.category !=
                      null &&
                      widget.job.category
                          .toString()
                          .isNotEmpty)
                    _sectionCard(
                      "Category",
                      widget.job.category.toString(),
                    ),*/

                    /// JOB TYPE
                    _sectionCard(
                      "job_type".tr,
                      job.jobType ??
                          "Full Time",
                    ),

                    /// EMPLOYER
                    _sectionCard(
                      "employer".tr,
                      job.employer!.fullName.toString() ??
                          "-",
                    ),

                    /// DEADLINE
                    if (job.applicationDeadline !=
                        null)
                      _sectionCard(
                        "Application Deadline",
                        job.applicationDeadline.toString(),
                      ),

                    const SizedBox(
                        height: 30),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    });
  }

  Widget _infoCard(
      IconData icon,
      String title,
      String value,
      ) {
    return Container(
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
        const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(
            18),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            color:
            const Color(
                0xffD4AF37),
          ),

          const SizedBox(
              height: 10),

          Text(
            title,
            style:
            const TextStyle(
              color:
              Colors.white60,
            ),
          ),

          const SizedBox(
              height: 5),

          Text(
            value,
            textAlign:
            TextAlign.center,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontWeight:
              FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard(
      String title,
      String value,
      ) {
    return Container(
      width: double.infinity,
      margin:
      const EdgeInsets.only(
          bottom: 12),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color:
        const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(
            18),
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style:
              const TextStyle(
                color:
                Colors.white60,
              ),
            ),
          ),

          Text(
            value,
            style:
            const TextStyle(
              color:
              Colors.white,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}