import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/core/model/sentReceivedInterestResponse/sentReceiveInterestResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';
import '../core/controller/matrimonyController/MatchesController.dart';

class SentInterestScreen extends StatefulWidget {
  const SentInterestScreen({super.key});

  @override
  State<SentInterestScreen> createState() =>
      _SentInterestScreenState();
}

class _SentInterestScreenState
    extends State<SentInterestScreen> {
  MatchesController controller=Get.put(MatchesController());



  void showCancelDialog(Sent interest) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title:  Text(
            "cancel_interest".tr,
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            "Are you sure you want to cancel the interest sent to ${interest.toUser!.fullName}?",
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
                "no".tr,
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

                setState(() {


                });

                ScaffoldMessenger.of(context).showSnackBar(

                  SnackBar(

                    backgroundColor: Colors.green,

                    content: Text(
                      "Interest cancelled successfully.",
                    ),
                  ),
                );

                /// Later
                /// controller.cancelInterestApi(interest.id);

              },

              child:  Text(
                "yes".tr,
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

          "sent_interest".tr,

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

        return controller.sentList.isEmpty

            ? emptyWidget()

            : RefreshIndicator(

          onRefresh: () async {

            controller.sentReceiveApi();
            await Future.delayed(
              const Duration(seconds: 1),
            );
          },

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.sentList.length,

            itemBuilder: (context,index){

              return sentInterestCard(
                controller.sentList[index],
              );

            },
          ),
        );
      })
    );
  }

  Widget sentInterestCard(Sent interest) {
    Color statusColor;

    switch (interest.status) {
      case "accepted":
        statusColor = Colors.green;
        break;
      case "rejected":
        statusColor = Colors.red;
        break;
      default:
        statusColor = Colors.orange;
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 18),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.30),
            blurRadius: 10,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// Profile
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
                    backgroundImage: NetworkImage(interest.toUser!.profile!.selfie !=null ?
                    interest.toUser!.profile!.selfie.toString()
                    :interest.toUser!.profile!.gender == "Male" ? "https://i.pravatar.cc/300?img=25" :"https://i.pravatar.cc/300?img=12"
                    ),
                  ),
                ),

                const SizedBox(width: 15),

                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      Row(
                        children: [

                          Expanded(
                            child: Text(
                              interest.toUser!.fullName.toString(),
                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                fontSize: 18,
                              ),
                            ),
                          ),

                          if (interest.toUser!.kycStatus=="verified")
                            const Icon(
                              Icons.verified,
                              color: Colors.blue,
                              size: 20,
                            ),
                        ],
                      ),

                      const SizedBox(height: 5),

                      Text(
                        "${Utils.calculateAgeInt(interest.toUser!.profile!.dateOfBirth.toString())} Years • ${interest.toUser!.profile!.currentCity}",
                        style: const TextStyle(
                          color: Colors.white70,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        interest.toUser!.profile!.occupation.toString(),
                        style: const TextStyle(
                          color: Colors.white60,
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
                  size: 16,
                  color: Color(0xffD4AF37),
                ),

                const SizedBox(width: 8),

                Expanded(
                  child: Text(
                    "Sent : ${Utils.formatDate(interest.createdAt)}",
                    style: const TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ),

                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor.withOpacity(.18),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    interest!.status.toString(),
                    style: TextStyle(
                      color: statusColor,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.person),
                label:  Text("view_profile".tr),
                onPressed: () {
                  Get.toNamed(
                    RouteName.partnerProfileScreen,
                    arguments: {
                      "matchId": interest.toUser?.id,
                      "from": "sent",
                    },
                  );
                },
                style: OutlinedButton.styleFrom(
                  foregroundColor: const Color(0xffD4AF37),
                  side: const BorderSide(
                    color: Color(0xffD4AF37),
                  ),
                  padding:
                  const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            if (interest.status == "Pending") ...[

              const SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  icon: const Icon(Icons.cancel),
                  label:  Text("cancel_interest".tr),
                  onPressed: () {
                    showCancelDialog(interest);
                  },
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
              Icons.favorite_border,
              size: 90,
              color: Colors.grey.shade700,
            ),

            const SizedBox(height: 20),

             Text(

              "no_interest_sent".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

             Text(

              "interest_you_will_send_appear_here".tr,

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

class SentInterestModel{

  final String image;
  final String name;
  final String age;
  final String city;
  final String occupation;
  final String status;
  final bool verified;
  final String sentDate;

  SentInterestModel({

    required this.image,
    required this.name,
    required this.age,
    required this.city,
    required this.occupation,
    required this.status,
    required this.verified,
    required this.sentDate,

  });

}