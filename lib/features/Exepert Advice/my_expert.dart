import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

import 'add_time_slot_dialog.dart';

class ExpertListScreen extends StatefulWidget {
  const ExpertListScreen({super.key});

  @override
  State<ExpertListScreen> createState() => _ExpertListScreenState();
}

class _ExpertListScreenState extends State<ExpertListScreen> {
  AdviceController controller=Get.put(AdviceController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.myAddedExpertApi();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
        centerTitle: true,
        title:  Text(
          "my_experts".tr,
          style: TextStyle(
            color: Color(0xffD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx((){
        return controller.myExpert.isEmpty
            ? _emptyWidget()
            :RefreshIndicator(
          onRefresh: () async{
            controller.myAddedExpertApi();
          },
          child: controller.isLoading.value
            ? Center(child: CircularProgressIndicator())
              : ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: controller.myExpert.length,
            itemBuilder: (context, index) {
              final item=controller.myExpert[index];
              return Container(
                margin: const EdgeInsets.only(bottom: 18),
                padding: const EdgeInsets.all(18),

                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white10,
                  ),
                ),

                child: Column(
                  children: [

                    CircleAvatar(
                      radius: 42,
                      backgroundColor: const Color(0xffD4AF37),

                      child: ClipOval(
                        child: Image.network(
                          item.image==null || item.image!.isEmpty?  "https://i.pravatar.cc/200" :item.image.toString(),
                          fit: BoxFit.cover,
                          width: 84,
                          height: 84,
                        ),
                      ),
                    ),

                    const SizedBox(height: 15),

                     Text(
                      item.user!.fullName.toString(),
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 6),

                    Text(
                      item.category.toString(),
                      style: TextStyle(
                        color: Colors.white60,
                        fontSize: 15,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius:
                              BorderRadius.circular(14),
                            ),
                            child:  Column(
                              children: [

                                Text(
                                  "experience".tr,
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  item.experienceYears.toString()+" years",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )

                              ],
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.all(14),
                            decoration: BoxDecoration(
                              color: Colors.black26,
                              borderRadius:
                              BorderRadius.circular(14),
                            ),
                            child:  Column(
                              children: [

                                Text(
                                  "fee".tr,
                                  maxLines: 1,
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 12
                                  ),
                                ),

                                SizedBox(height: 5),

                                Text(
                                  "₹"+item.consultationFee.toString(),
                                  style: TextStyle(
                                    color: Color(0xffD4AF37),
                                    fontWeight: FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                )

                              ],
                            ),
                          ),
                        ),


                      ],
                    ),
                     SizedBox(height: 12),
                    if (item.expertSchedules!.isNotEmpty) ...[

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
                            children: [

                              Text(
                                DateFormat("dd MMM yyyy")
                                    .format(
                                  DateTime.parse(
                                    item.expertSchedules!.first!.startDateTime.toString(),
                                  ),
                                ),
                                style: TextStyle(color: Colors.white54),
                              ),
                              SizedBox(height: 5,),
                              Text(
                                "${DateFormat("hh:mm a").format(DateTime.parse(item.expertSchedules!.first!.startDateTime.toString()))}"
                                    " - "
                                    "${DateFormat("hh:mm a").format(DateTime.parse(item.expertSchedules!.first!.endDateTime.toString()))}",
                                style: TextStyle(color: Colors.white),
                              ),
                              SizedBox(height: 5,),
                              Text(
                                item.expertSchedules!.first!.status.toString(),
                                style: TextStyle(color: Colors.green,fontWeight: FontWeight.bold),
                              ),

                            ],
                          ),
                        ),
                      ),


                    ],

                    SizedBox(height: 12,),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton.icon(
                        onPressed: () {
                          showDialog(
                            context: context,
                            builder: (_) => AddTimeSlotDialog(
                              onCreate: ({
                                required meetingUrl,
                                required startDateTime,
                                required endDateTime,
                                required description,
                              }) {

                                print(meetingUrl);
                                print(startDateTime);
                                print(endDateTime);
                                print(description);

                                // Call your API here
                                // controller.addTimeSlotApi(...);


                                item.expertSchedules!.isEmpty
                                    ? controller.scheduleMyMetingApi(meetingUrl,startDateTime.toString(),endDateTime.toString(),description,item.userId.toString())
                                    : controller.updateMyMetingApi(meetingUrl,startDateTime.toString(),endDateTime.toString(),description,item.expertSchedules!.first.id.toString());
                              },
                            ),
                          );
                        },

                        style: ElevatedButton.styleFrom(
                          backgroundColor:
                          const Color(0xffD4AF37),
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius.circular(14),
                          ),
                        ),

                        icon:  Icon( item.expertSchedules!.isEmpty
                            ? Icons.add
                            : Icons.edit,),

                        label:  Text(
                          item.expertSchedules!.isEmpty
                              ? "add_time_slot".tr
                              : "update_time_slot".tr,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    )

                  ],
                ),
              );
            },
          )
        );
      })
    );
  }

  Widget _emptyWidget() {

    return Center(

      child: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(
              Icons.people,
              size: 90,
              color: Colors.grey.shade700,
            ),

            const SizedBox(height: 20),

            Text(

              "No Expert Added".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

            Text(

              "All your added expert will appear here".tr,

              textAlign: TextAlign.center,

              style: TextStyle(
                color: Colors.white60,
                fontSize: 15,
              ),
            ),
          ],
        ),
      ),
    );
  }
}