import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:athah_growth/features/core/model/appliedJobResponse/appliedJobResponse.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';
import '../../utils/utils.dart';

class SavedJobsScreen extends StatefulWidget {
  const SavedJobsScreen({super.key});

  @override
  State<SavedJobsScreen> createState() =>
      _SavedJobsScreenState();
}

class _SavedJobsScreenState
    extends State<SavedJobsScreen> {
  
  JobController controller=Get.put(JobController());


  void showRemoveDialog(AppliedJob job) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title:  Text(
            "remove_save_job".tr,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(

            "Remove '${job.job!.title}' from your saved jobs?",

            style: const TextStyle(
              color: Colors.white70,
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {

                Navigator.pop(context);

              },

              child:  Text(

                "cancel".tr,

                style: TextStyle(
                  color: Colors.white70,
                ),
              ),
            ),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),

              onPressed: () {
                Navigator.pop(context);
                controller.deleteJobApi(job.id.toString());


                /// Later
                /// controller.removeSavedJob(job.id);

              },

              child:  Text(

                "remove".tr,

                style: TextStyle(
                  color: Colors.white,
                ),
              ),
            ),

          ],
        );
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.appliedAllJobApi();

    });
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(

        backgroundColor: const Color(0xff121212),

        elevation: 0,

        centerTitle: true,
        iconTheme: IconThemeData(color: Colors.white),

        title:  Text(

          "saved_job".tr,

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx((){
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }


        return controller.savedJobs.isEmpty

            ? emptyWidget()

            : RefreshIndicator(

          onRefresh: () async {

            controller.appliedAllJobApi();
            await Future.delayed(
                const Duration(seconds: 2));

          },

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.savedJobs.length,

            itemBuilder: (context,index){

              return savedJobCard(controller.savedJobs[index]);

            },
          ),
        );
      })
    );
  }

  Widget savedJobCard(AppliedJob job) {

    return Container(

      margin: const EdgeInsets.only(bottom: 20),

      decoration: BoxDecoration(

        color: const Color(0xff1E1F25),

        borderRadius: BorderRadius.circular(22),

        boxShadow: [

          BoxShadow(

            color: Colors.black.withOpacity(.25),

            blurRadius: 12,

            offset: const Offset(0,5),

          ),

        ],
      ),

      child: Padding(

        padding: const EdgeInsets.all(18),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            /// Company Logo & Details

            Row(

              children: [

                Container(

                  height: 70,

                  width: 70,

                  padding: const EdgeInsets.all(10),

                  decoration: BoxDecoration(

                    color: Colors.white,

                    borderRadius: BorderRadius.circular(16),

                  ),

                  child: Icon(

                    Icons.business,

                    size: 40,

                    color: Colors.black54,

                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(

                        job.job!.title.toString(),

                        style: const TextStyle(

                          color: Colors.white,

                          fontWeight: FontWeight.bold,

                          fontSize: 18,

                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(

                        job.job!.employer!.fullName.toString(),

                        style: const TextStyle(

                          color: Colors.white70,

                          fontSize: 15,

                        ),
                      ),

                      const SizedBox(height: 8),

                      Container(

                        padding: const EdgeInsets.symmetric(

                          horizontal: 12,

                          vertical: 6,

                        ),

                        decoration: BoxDecoration(

                          color: Colors.amber.withOpacity(.18),

                          borderRadius: BorderRadius.circular(20),

                        ),

                        child:  Text(

                          "saved".tr,

                          style: TextStyle(

                            color: Color(0xffD4AF37),

                            fontWeight: FontWeight.bold,

                          ),
                        ),
                      ),

                    ],
                  ),
                ),

                IconButton(

                  onPressed: (){

                    showRemoveDialog(job);

                  },

                  icon: const Icon(

                    Icons.favorite,

                    color: Colors.red,

                  ),
                ),

              ],
            ),

            const SizedBox(height: 18),

            Divider(color: Colors.grey.shade800),

            const SizedBox(height: 15),

            Row(

              children: [

                const Icon(

                  Icons.location_on,

                  color: Color(0xffD4AF37),

                  size: 18,

                ),

                const SizedBox(width: 8),

                Expanded(

                  child: Text(

                    job.job!.city.toString(),

                    style: const TextStyle(

                      color: Colors.white70,

                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(

              children: [

                const Icon(

                  Icons.currency_rupee,

                  color: Colors.green,

                  size: 18,

                ),

                const SizedBox(width: 8),

                Expanded(

                  child: Text(

                    "₹${Utils.formatSalaryLPA(job.job!.salaryMin!)} - ${Utils.formatSalaryLPA(job.job!.salaryMax!)} LPA",
                    style: const TextStyle(

                      color: Colors.white70,

                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(

              children: [

                const Icon(

                  Icons.work_history,

                  color: Colors.orange,

                  size: 18,

                ),

                const SizedBox(width: 8),

                Expanded(

                  child: Text(

                    job.job!.experienceRequired.toString()+" Years",

                    style: const TextStyle(

                      color: Colors.white70,

                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 12),

            Row(

              children: [

                const Icon(

                  Icons.favorite,

                  color: Colors.red,

                  size: 18,

                ),

                const SizedBox(width: 8),

                Expanded(

                  child: Text(

                    "Saved on ${Utils.formatDate(job.createdAt)}",

                    style: const TextStyle(

                      color: Colors.white70,

                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 22),

            SizedBox(

              width: double.infinity,

              child: OutlinedButton.icon(

                onPressed: (){
                  Get.toNamed(RouteName.jobDetailScreenScreen,arguments: {"jobId":job.id.toString(),"from":"saved"});
                  /// Navigate Job Details

                },

                icon: const Icon(Icons.visibility),

                label:  Text("view_details".tr),

                style: OutlinedButton.styleFrom(

                  foregroundColor: const Color(0xffD4AF37),

                  side: const BorderSide(

                    color: Color(0xffD4AF37),

                  ),

                  padding: const EdgeInsets.symmetric(

                    vertical: 14,

                  ),

                  shape: RoundedRectangleBorder(

                    borderRadius: BorderRadius.circular(12),

                  ),
                ),
              ),
            ),

            const SizedBox(height: 15),

            SizedBox(

              width: double.infinity,

              child: ElevatedButton.icon(

                onPressed: (){

                  /// Apply Job API
                  ///
                  controller.JobApplyApi(job.id.toString());

                },

                icon: const Icon(Icons.send),

                label:  Text("apply_now".tr),

                style: ElevatedButton.styleFrom(

                  backgroundColor: const Color(0xffD4AF37),

                  foregroundColor: Colors.black,

                  padding: const EdgeInsets.symmetric(

                    vertical: 14,

                  ),

                  shape: RoundedRectangleBorder(

                    borderRadius: BorderRadius.circular(12),

                  ),
                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

  Widget emptyWidget() {

    return Center(

      child: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(

              Icons.bookmark_border_rounded,

              size: 90,

              color: Colors.grey.shade700,

            ),

            const SizedBox(height: 20),

             Text(

              "no_saved_job".tr,

              style: TextStyle(

                color: Colors.white,

                fontWeight: FontWeight.bold,

                fontSize: 22,

              ),
            ),

            const SizedBox(height: 10),

            const Text(

              "Jobs you save for later will appear here.",

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white60,

                fontSize: 15,

              ),
            ),

            const SizedBox(height: 25),



          ],
        ),
      ),
    );
  }

}

class SavedJobModel {

  final String companyLogo;
  final String companyName;
  final String jobTitle;
  final String location;
  final String salary;
  final String experience;
  final String savedDate;

  SavedJobModel({

    required this.companyLogo,
    required this.companyName,
    required this.jobTitle,
    required this.location,
    required this.salary,
    required this.experience,
    required this.savedDate,

  });

}