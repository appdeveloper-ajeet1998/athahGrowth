import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:athah_growth/features/core/model/sentReceivedInterestResponse/sentReceiveInterestResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';

class ReceivedInterestScreen extends StatefulWidget {
  const ReceivedInterestScreen({super.key});

  @override
  State<ReceivedInterestScreen> createState() =>
      _ReceivedInterestScreenState();
}

class _ReceivedInterestScreenState
    extends State<ReceivedInterestScreen> {
  MatchesController controller=Get.put(MatchesController());



  void showAcceptDialog(Received interest) {
    Get.defaultDialog(

      title: "accept_interest".tr,

      titleStyle: const TextStyle(
        fontWeight: FontWeight.bold,
      ),

      middleText:
      "Do you want to accept ${interest.fromUser!.fullName}'s interest?",

      radius: 18,

      textCancel: "no".tr,

      textConfirm: "yes".tr,

      confirmTextColor: Colors.white,

      buttonColor: Colors.green,

      onConfirm: () {
        Get.back();
        controller.acceptRejectInterestApi("accepted", interest.id.toString());

      /*  Get.back();

        Get.snackbar(
          "Success",
          "${interest.fromUser!.fullName}'s interest accepted.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.green,
          colorText: Colors.white,
        );

        setState(() {
          interests.remove(interest);
        });
*/
        /// Later
        /// controller.acceptInterestApi(interest.id);
      },
    );
  }

  void showRejectDialog(Received interest) {

    Get.defaultDialog(

      title: "reject_interest".tr,

      titleStyle: const TextStyle(
        fontWeight: FontWeight.bold,
      ),

      middleText:
      "Are you sure you want to reject ${interest.fromUser!.fullName}?",

      radius: 18,

      textCancel: "no".tr,

      textConfirm: "yes".tr,

      confirmTextColor: Colors.white,

      buttonColor: Colors.red,

      onConfirm: () {
        Get.back();
        controller.acceptRejectInterestApi("rejected", interest.id.toString());
       /* Get.back();

        Get.snackbar(
          "Rejected",
          "${interest.fromUser!.fullName.toString()}'s interest rejected.",
          snackPosition: SnackPosition.BOTTOM,
          backgroundColor: Colors.red,
          colorText: Colors.white,
        );

        setState(() {
          interests.remove(interest);
        });*/

        /// Later
        /// controller.rejectInterestApi(interest.id);
      },
    );
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.sentReceiveApi();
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
          "received_interest".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx((){
        return controller.receivedList.isEmpty
            ? _emptyWidget()
            : RefreshIndicator(

          onRefresh: () async {
            controller.sentReceiveApi();
            await Future.delayed(
              const Duration(seconds: 1),
            );
          },

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.receivedList.length,

            itemBuilder: (context, index) {

              final interest = controller.receivedList[index];

              return receivedInterestCard(
                interest,
              );
            },
          ),
        );
      })
    );
  }

  Widget receivedInterestCard(Received interest) {

    return Container(

      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(

        color: const Color(0xff1E1F25),

        borderRadius: BorderRadius.circular(22),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),

      child: Padding(

        padding: const EdgeInsets.all(18),

        child: Column(

          crossAxisAlignment: CrossAxisAlignment.start,

          children: [

            ///========================
            /// Profile
            ///========================

            Row(

              children: [

                Container(

                  decoration: BoxDecoration(

                    shape: BoxShape.circle,

                    border: Border.all(
                      color: const Color(0xffD4AF37),
                      width: 2,
                    ),
                  ),

                  child: CircleAvatar(

                    radius: 38,

                    backgroundImage:
                    NetworkImage(interest.fromUser!.profile!.selfie !=null ?
                    interest.fromUser!.profile!.selfie.toString()
                        :interest.fromUser!.profile!.gender == "Male" ? "https://i.pravatar.cc/300?img=25" :"https://i.pravatar.cc/300?img=12"
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Row(

                        children: [

                          Expanded(

                            child: Text(

                              interest.fromUser!.fullName.toString(),

                              style: const TextStyle(

                                color: Colors.white,

                                fontSize: 18,

                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          if (interest.fromUser!.kycStatus=="verified")

                            const Icon(
                              Icons.verified,
                              color: Colors.blue,
                              size: 20,
                            ),
                        ],
                      ),

                      const SizedBox(height: 6),

                      Text(

                        "${Utils.calculateAge(interest.fromUser!.profile!.dateOfBirth.toString())} Years • ${interest.fromUser!.profile!.currentCity}",

                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(

                        interest.fromUser!.profile!.occupation.toString(),

                        style: const TextStyle(
                          color: Colors.white54,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            Divider(
              color: Colors.grey.shade800,
            ),

            const SizedBox(height: 12),

            Row(

              children: [

                const Icon(
                  Icons.calendar_today,
                  size: 17,
                  color: Color(0xffD4AF37),
                ),

                const SizedBox(width: 8),

                Text(

                  "Received : ${Utils.formatDate(interest.createdAt)}",

                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 18),

            SizedBox(

              width: double.infinity,

              child: OutlinedButton.icon(

                icon: const Icon(Icons.person),

                label:  Text("view_profile".tr),

                onPressed: () {

                  Get.toNamed(
                    RouteName.partnerProfileScreen,
                    arguments: {
                      "matchId": interest.fromUser?.id,
                      "from": "received",
                    },
                  );
                },

                style: OutlinedButton.styleFrom(

                  foregroundColor:
                  const Color(0xffD4AF37),

                  side: const BorderSide(
                    color: Color(0xffD4AF37),
                  ),

                  padding:
                  const EdgeInsets.symmetric(
                    vertical: 14,
                  ),

                  shape:
                  RoundedRectangleBorder(

                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 18),

            if(interest.status?.toLowerCase()=="pending")
            Row(

              children: [

                Expanded(

                  child: ElevatedButton.icon(

                    icon: const Icon(Icons.close),

                    label:  Text("reject".tr),

                    onPressed: () {

                      showRejectDialog(
                        interest,
                      );
                    },

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.red.shade600,

                      foregroundColor:
                      Colors.white,

                      padding:
                      const EdgeInsets.symmetric(
                        vertical: 14,
                      ),

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(width: 14),

                Expanded(

                  child: ElevatedButton.icon(

                    icon: const Icon(Icons.check),

                    label:  Text("accept".tr),

                    onPressed: () {

                      showAcceptDialog(
                        interest,
                      );
                    },

                    style:
                    ElevatedButton.styleFrom(

                      backgroundColor:
                      Colors.green,

                      foregroundColor:
                      Colors.white,

                      padding:
                      const EdgeInsets.symmetric(
                        vertical: 14,
                      ),

                      shape:
                      RoundedRectangleBorder(

                        borderRadius:
                        BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            if(interest.status?.toLowerCase() !="pending")
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(
                    "accepted".tr,
                    style: TextStyle(
                      color: Colors.green,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            if(interest.status?.toLowerCase() =="rejected")
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                   Text(
                    "rejected".tr,
                    style: TextStyle(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              )
          ],
        ),
      ),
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
              Icons.favorite_border_rounded,
              size: 90,
              color: Colors.grey.shade700,
            ),

            const SizedBox(height: 20),

             Text(

              "no_received_interest".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

             Text(

              "people_who_will_send_inerest_appear_here".tr,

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

class ReceivedInterestModel {

  final String image;
  final String name;
  final String age;
  final String city;
  final String occupation;
  final bool verified;
  final String sentDate;

  ReceivedInterestModel({

    required this.image,
    required this.name,
    required this.age,
    required this.city,
    required this.occupation,
    required this.verified,
    required this.sentDate,
  });

}