import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:athah_growth/features/core/model/mymatchResponse/myMatchResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';

class MyMatchesScreen extends StatefulWidget {
  const MyMatchesScreen({super.key});

  @override
  State<MyMatchesScreen> createState() =>
      _MyMatchesScreenState();
}

class _MyMatchesScreenState
    extends State<MyMatchesScreen> {
  MatchesController controller=Get.put(MatchesController());

  final List<MyMatchModel> matches = [

    MyMatchModel(
      image: "https://i.pravatar.cc/300?img=11",
      name: "Priya Sharma",
      age: "25",
      city: "Delhi",
      occupation: "Software Engineer",
      mobile: "9876543210",
      verified: true,
      online: true,
    ),

    MyMatchModel(
      image: "https://i.pravatar.cc/300?img=23",
      name: "Anjali Verma",
      age: "27",
      city: "Jaipur",
      occupation: "Doctor",
      mobile: "9876543211",
      verified: false,
      online: false,
    ),

    MyMatchModel(
      image: "https://i.pravatar.cc/300?img=34",
      name: "Neha Gupta",
      age: "24",
      city: "Lucknow",
      occupation: "Teacher",
      mobile: "9876543212",
      verified: true,
      online: true,
    ),
  ];

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.myMatchUserApi();
  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(

        backgroundColor: const Color(0xff121212),

        centerTitle: true,

        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),

        title:  Text(
          "my_matches".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Obx((){

        return controller.myConnectionList.isEmpty

            ? emptyWidget()

            : RefreshIndicator(

          onRefresh: () async {
            controller.myMatchUserApi();
            await Future.delayed(
                const Duration(seconds: 1));

          },

          child: ListView.builder(

            padding: const EdgeInsets.all(16),

            itemCount: controller.myConnectionList.length,

            itemBuilder: (context,index){

              return matchCard(controller.myConnectionList[index]);

            },
          ),
        );
      })
    );
  }

  Widget matchCard(MyConnection match) {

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
          )

        ],
      ),

      child: Column(

        children: [

          /// MATCH BANNER
          Container(

            width: double.infinity,

            padding: const EdgeInsets.symmetric(
              vertical: 10,
            ),

            decoration: const BoxDecoration(

              color: Color(0xffD4AF37),

              borderRadius: BorderRadius.only(

                topLeft: Radius.circular(22),

                topRight: Radius.circular(22),

              ),
            ),

            child:  Center(

              child: Row(

                mainAxisSize: MainAxisSize.min,

                children: [

                  Icon(
                    Icons.favorite,
                    color: Colors.red,
                  ),

                  SizedBox(width: 8),

                  Text(

                    "its_match".tr,

                    style: TextStyle(

                      color: Colors.black,

                      fontWeight: FontWeight.bold,

                      fontSize: 17,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Padding(

            padding: const EdgeInsets.all(18),

            child: Column(

              children: [

                /// PROFILE

                Row(

                  children: [

                    Stack(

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

                            radius: 42,

                            backgroundImage:
                            NetworkImage(match.user!.profile!.selfie !=null ?
                            match.user!.profile!.selfie.toString()
                                :match.user!.profile!.gender == "Male" ? "https://i.pravatar.cc/300?img=25" :"https://i.pravatar.cc/300?img=12"
                            ),
                          ),
                        ),

                        if(match.user!.isOnline==true)
                          Positioned(

                            right: 4,

                            bottom: 4,

                            child: Container(

                              height: 16,

                              width: 16,

                              decoration: BoxDecoration(

                                color: Colors.green,

                                shape: BoxShape.circle,

                                border: Border.all(

                                  color: Colors.white,

                                  width: 2,
                                ),
                              ),
                            ),
                          ),
                      ],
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

                                  match.user!.fullName.toString(),

                                  style: const TextStyle(

                                    color: Colors.white,

                                    fontSize: 19,

                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),
                              ),

                              if(match.user!.kycStatus=="verified")

                                const Icon(

                                  Icons.verified,

                                  color: Colors.blue,

                                  size: 20,
                                ),
                            ],
                          ),

                          const SizedBox(height: 6),

                          Text(

                            "${Utils.formatDate(match.user!.profile!.dateOfBirth)} Years",

                            style: const TextStyle(

                              color: Colors.white70,
                            ),
                          ),

                          const SizedBox(height: 5),

                          Row(

                            children: [

                              const Icon(

                                Icons.location_on,

                                color: Color(0xffD4AF37),

                                size: 18,
                              ),

                              const SizedBox(width: 5),

                              Text(

                                match.user!.profile!.currentCity.toString(),

                                style: const TextStyle(

                                  color: Colors.white70,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 5),

                          Text(

                            match.user!.profile!.occupation.toString(),

                            style: const TextStyle(

                              color: Colors.white60,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 20),

                Divider(
                  color: Colors.grey.shade800,
                ),

                const SizedBox(height: 18),

                /// CALL & CHAT

                Row(

                  children: [

                    Expanded(

                      child: ElevatedButton.icon(

                        onPressed: () {
                          Utils.makeCall(match.user!.mobile.toString());

                          /// Call API / Dialer

                        },

                        icon: const Icon(Icons.call),

                        label:  Text("call".tr),

                        style: ElevatedButton.styleFrom(

                          backgroundColor: Colors.green,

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

                    const SizedBox(width: 15),

                    Expanded(

                      child: ElevatedButton.icon(

                        onPressed: () {

                          /// Chat Screen
                           Utils.openWhatsApp(match.user!.mobile.toString());

                        },

                        icon: const Icon(Icons.chat),

                        label:  Text("chat".tr),

                        style: ElevatedButton.styleFrom(

                          backgroundColor:
                          const Color(0xffD4AF37),

                          foregroundColor: Colors.black,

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
                  ],
                ),

                const SizedBox(height: 15),

                SizedBox(

                  width: double.infinity,

                  child: OutlinedButton.icon(

                    onPressed: () {

                      /// View Profile
                      Get.toNamed(
                        RouteName.partnerProfileScreen,
                        arguments: {
                          "matchId": match.user?.id,
                          "from": "matches",
                        },
                      );

                    },

                    icon: const Icon(Icons.person),

                    label:  Text("view_profile".tr),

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

              ],
            ),
          ),
        ],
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

              "no_match_available".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 10),

            const Text(

              "All your matches will appear here.",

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

class MyMatchModel{

  final String image;
  final String name;
  final String age;
  final String city;
  final String occupation;
  final String mobile;
  final bool verified;
  final bool online;

  MyMatchModel({

    required this.image,
    required this.name,
    required this.age,
    required this.city,
    required this.occupation,
    required this.mobile,
    required this.verified,
    required this.online,

  });

}