import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:athah_growth/features/core/model/advice_expert_response/advice_expert_response.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:intl/intl.dart';

import 'book_session_popup.dart';

class ExpertDetailsScreen extends StatefulWidget {
  ExpertData expert;

   ExpertDetailsScreen({
    super.key,
    required this.expert,
  });

  @override
  State<ExpertDetailsScreen> createState() => _ExpertDetailsScreenState();

  static Widget _statCard(
      String title, String value) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: const TextStyle(
              color: Color(0xffD4AF37),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white60,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _chip(String text) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style:
        const TextStyle(color: Colors.white),
      ),
    );
  }

  static Widget _reviewCard(
      String name, String review,String star) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(18),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Row(
            children: [
              Text(
                star,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
              const Icon(
                Icons.star,
                color: Colors.amber,
                size: 18,
              ),
              const SizedBox(width: 5),
              Text(
                name,
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          Text(
            review,
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _slot(String time) {
    return Chip(
      label: Text(time),
      backgroundColor:
      const Color(0xffD4AF37),
    );
  }
}

class _ExpertDetailsScreenState extends State<ExpertDetailsScreen> {
  AdviceController controller=Get.put(AdviceController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.adviceExpertDetails(widget.expert.id.toString());
  }

  @override
  Widget build(BuildContext context) {
    return Obx((){
      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );

      }

      if (controller.detailData.value==null) {
        return  Center(
          child: Text("no_detail_found".tr,style: TextStyle(color: Colors.white,fontSize: 20,fontStyle: FontStyle.normal),),
        );

      }
      final expert = controller.detailData.value;
      return Scaffold(
        backgroundColor: const Color(0xff121212),
        bottomNavigationBar: Container(
          padding: const EdgeInsets.all(16),
          color: const Color(0xff1E1F25),

          child: SafeArea(
            child: Row(
              children: [

                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.chat),
                    label:  Text("chat".tr),
                    onPressed: () {
                      print("mobile ${controller.mobileNo.value}");
                      Utils.openWhatsApp(controller.mobileNo.value);
                    },
                  ),
                ),

                const SizedBox(width: 10),

                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(0xffD4AF37),
                      foregroundColor:
                      Colors.black,
                    ),
                    onPressed: () {
                      /* showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (_) =>  BookSessionPopup(expertId: widget.expert.id.toString(),fee: widget.expert.consultationFee.toString(),),
                    );*/

                      Utils.makeCall(controller.mobileNo.value);

                    },
                    child:  Text(
                      "call".tr,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        body: CustomScrollView(
          slivers: [

            SliverAppBar(
              expandedHeight: 350,
              pinned: true,
              backgroundColor:
              const Color(0xff121212),

              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [

                    Image.network(
                      expert!.expert!.image.toString(),
                      fit: BoxFit.cover,
                    ),

                    Container(
                      decoration:
                      const BoxDecoration(
                        gradient:
                        LinearGradient(
                          begin:
                          Alignment.topCenter,
                          end:
                          Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Color(0xff121212),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SliverToBoxAdapter(
              child: Padding(
                padding:
                const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                    Text(
                      expert.expert!.user!.fullName.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 28,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      expert.expert!.expertise.toString(),
                      style: const TextStyle(
                        color: Color(0xffD4AF37),
                        fontSize: 18,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [
                        Expanded(
                          child: ExpertDetailsScreen._statCard(
                            "experience".tr,
                            (expert.expert!.experienceYears.toString()) +" Years",
                          ),
                        ),
                        const SizedBox(width: 10),
                        /* Expanded(
                        child: ExpertDetailsScreen._statCard(
                          "Rating",
                          widget.expert.rating.toString(),
                        ),
                      ),*/

                        const SizedBox(width: 10),


                        Expanded(
                          child: ExpertDetailsScreen._statCard(
                            "fee".tr,
                            "₹"+expert.expert!.consultationFee.toString(),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 25),

                     Text(
                      "about_expert".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 10),

                     Text(
                      expert.expert!.description.toString(),
                      style: TextStyle(
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 25),

                     Text(
                      "expertise".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontWeight:
                        FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),

                    const SizedBox(height: 15),

                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: [
                        ExpertDetailsScreen._chip(expert.expert!.expertise.toString()),
                        // ExpertDetailsScreen._chip("Interview Prep"),
                        // ExpertDetailsScreen._chip("Resume Review"),
                        // ExpertDetailsScreen._chip("Leadership"),
                      ],
                    ),
                    SizedBox(height: 12),
                    if (expert.expert!.expertSchedules!.isNotEmpty) ...[

                      SizedBox(
                        width: double.infinity,
                        child: Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: Colors.black26,
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                          child:  Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              Text(
                                DateFormat("dd MMM yyyy")
                                    .format(
                                  DateTime.parse(
                                    expert.expert!.expertSchedules!.first!.startDateTime.toString(),
                                  ),
                                ),
                                style: TextStyle(color: Colors.white54),
                              ),
                              SizedBox(height: 5,),
                              Text(
                                "${DateFormat("hh:mm a").format(DateTime.parse(expert.expert!.expertSchedules!.first!.startDateTime.toString()))}"
                                    " - "
                                    "${DateFormat("hh:mm a").format(DateTime.parse(expert.expert!.expertSchedules!.first!.endDateTime.toString()))}",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(height: 10,),
                              Text(
                                expert.expert!.expertSchedules!.first.description.toString(),
                                style: TextStyle(color: Colors.white54),
                              ),
                              SizedBox(height: 5,),
                              // Text(
                              //   expert.expert!.expertSchedules!.first!.status.toString(),
                              //   style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),
                              // ),

                              Row(
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  ElevatedButton.icon(

                                    onPressed: () {
                                      print(expert.expert!.expertSchedules!.first!.meetingUrl.toString());
                                      Utils.openMeeting(expert.expert!.expertSchedules!.first!.meetingUrl.toString());
                                    },

                                    icon: const Icon(Icons.video_call),

                                    label:  Text("join".tr),

                                    style: ElevatedButton.styleFrom(

                                      backgroundColor: Colors.green,

                                      foregroundColor: Colors.white,

                                      padding: const EdgeInsets.symmetric(
                                        vertical: 14,
                                        horizontal: 20
                                      ),

                                      shape: RoundedRectangleBorder(

                                        borderRadius:
                                        BorderRadius.circular(12),
                                      ),
                                    ),
                                  ),
                                ],
                              )

                            ],
                          ),
                        ),
                      ),


                    ],



                    SizedBox(height: 100),
                  ],
                ),
              ),
            ),
          ],
        ),

      );
    });


  }
}