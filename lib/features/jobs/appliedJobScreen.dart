import 'package:athah_growth/features/core/controller/jobController/job_controller.dart';
import 'package:athah_growth/features/core/model/appliedJobResponse/appliedJobResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:http/http.dart';

import '../../utils/route_name.dart';

class AppliedJobsScreen extends StatefulWidget {
  const AppliedJobsScreen({super.key});

  @override
  State<AppliedJobsScreen> createState() =>
      _AppliedJobsScreenState();
}

class _AppliedJobsScreenState
    extends State<AppliedJobsScreen> {
  JobController controller=Get.put(JobController());


  void showWithdrawDialog(AppliedJob job) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            "Withdraw Application",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            "Are you sure you want to withdraw your application for\n\n${job.job!.title}?",
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "Cancel",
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


                /// Later
                /// controller.withdrawJobApplication(job.id);

              },

              child: const Text(
                "Withdraw",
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
          "applied_job".tr,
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

        return controller.appliedJobs.isEmpty

            ? emptyWidget()

            : RefreshIndicator(

          onRefresh: () async {
            controller.appliedAllJobApi();
            await Future.delayed(
                const Duration(seconds: 2));

          },

          child: ListView.builder(

            padding:
            const EdgeInsets.all(16),

            itemCount: controller.appliedJobs.length,

            itemBuilder: (context,index){

              return appliedJobCard(
                  controller.appliedJobs[index]);

            },
          ),
        );
      })
    );
  }

  Widget appliedJobCard(AppliedJob job) {

    Color statusColor;

    switch (job.status?.toLowerCase()) {
      case "applied":
        statusColor = Colors.green;
        break;

      case "Under Review":
        statusColor = Colors.orange;
        break;

      case "Shortlisted":
        statusColor = Colors.purple;
        break;

      case "Interview":
        statusColor = Colors.teal;
        break;

      case "Selected":
        statusColor = Colors.green;
        break;

      case "Rejected":
        statusColor = Colors.red;
        break;

      default:
        statusColor = Colors.grey;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Company Logo + Job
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
                  child: Icon(Icons.business,
                      color: Colors.black54, size: 40)
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [

                      Text(
                        job.job!.title.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),

                      const SizedBox(height: 6),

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
                          color: statusColor.withOpacity(.18),
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                        child: Text(
                          job.status.toString().toUpperCase(),
                          style: TextStyle(
                            color: statusColor,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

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
                    job.job!.experienceRequired.toString() +" Years",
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
                  Icons.calendar_month,
                  color: Color(0xffD4AF37),
                  size: 18,
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    "Applied on ${Utils.formatDate(job.createdAt)}",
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
                onPressed: () {
                  Get.toNamed(RouteName.jobDetailScreenScreen,arguments: {"jobId":job.id.toString(),"from":"applied"});
                  /// View Job Details

                },
                icon: const Icon(Icons.visibility),
                label:  Text("view_details".tr),
                style: OutlinedButton.styleFrom(
                  foregroundColor:
                  const Color(0xffD4AF37),
                  side: const BorderSide(
                    color: Color(0xffD4AF37),
                  ),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            if (job.status == "Applied" ||
                job.status == "Under Review") ...[

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {

                    showWithdrawDialog(job);

                  },
                  icon: const Icon(Icons.cancel),
                  label: const Text("Withdraw Application"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      vertical: 14,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius:
                      BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
            ]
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
              Icons.work_outline_rounded,
              size: 90,
              color: Colors.grey.shade700,
            ),

            const SizedBox(height: 20),

             Text(

              "no_applied_job".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

             Text(

              "jobs_apply_will_appear_here".tr,

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.white60,
                fontSize: 15,
              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(

              onPressed: () {

                /// Navigate to Job Listing Screen

              },

              icon: const Icon(Icons.search),

              label: const Text("Explore Jobs"),

              style: ElevatedButton.styleFrom(

                backgroundColor: const Color(0xffD4AF37),

                foregroundColor: Colors.black,

                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 14,
                ),

                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

}

class AppliedJobModel {

  final String companyLogo;
  final String companyName;
  final String jobTitle;
  final String location;
  final String salary;
  final String experience;
  final String appliedDate;
  final String status;

  AppliedJobModel({

    required this.companyLogo,
    required this.companyName,
    required this.jobTitle,
    required this.location,
    required this.salary,
    required this.experience,
    required this.appliedDate,
    required this.status,

  });

}