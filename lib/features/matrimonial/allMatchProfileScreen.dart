import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/partner_card.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/route_name.dart';
import '../../utils/utils.dart';

class Allmatchprofilescreen extends StatefulWidget {
  const Allmatchprofilescreen({super.key});

  @override
  State<Allmatchprofilescreen> createState() => _AllmatchprofilescreenState();
}

class _AllmatchprofilescreenState extends State<Allmatchprofilescreen> {
  MatchesController controller=Get.put(MatchesController());
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.matchesApi("all");
    });

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: const Color(0xff121212),
        title:  Text("all_profiles".tr,style: TextStyle(color: Colors.white),),
        iconTheme: const IconThemeData(
          color: Colors.white, // Changes the back arrow color to amber
        ),
      ),
      body: Obx((){

        return controller.matchesList.isEmpty
            ? _emptyWidget()
            : RefreshIndicator(

          onRefresh: () async {
            controller.matchesApi("all");
            await Future.delayed(
              const Duration(seconds: 1),
            );
          },

          child: Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
                vertical: 15
              ),
              itemCount: controller.matchesList.length,
              itemBuilder: (context, index) {
                var item=controller.matchesList[index];
                return PartnerCard(
                  image: item.profile!.selfie !=null
                      ? item.profile!.selfie.toString()
                      : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                  name: item.fullName.toString(),
                  age:   item.profile!.dateOfBirth != null ?  Utils.calculateAgeInt(item.profile!.dateOfBirth.toString()) : 25,
                  city: item.profile!.currentCity.toString(),
                  profession: item.profile!.designation.toString(),
                  education: item.profile!.degree.toString(),
                  religion: item.profile!.religion.toString(),
                  company: item.profile!.companyName.toString(),
                  income: item.profile!.income.toString(),
                  matchPercentage: 92,
                  verified: item.profile!.isVerifiedBadge as bool,

                  onInterest: () {
                    controller.profileStausApi("interest",item.id.toString(),item.mobile.toString());
                  },

                  onChat: () {
                    controller.profileStausApi("chat",item.id.toString(),item.mobile.toString());
                  },

                  onCall: () {
                    controller.profileStausApi("call",item.id.toString(),item.mobile.toString());
                  },

                  onViewProfile: () {
                    Get.toNamed(
                      RouteName.partnerProfileScreen,
                      arguments: {
                        "matchId": item.id,
                        "from": "matches",
                      },
                    );
                  },
                );
              },
            ),
          ),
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
              Icons.favorite_border_rounded,
              size: 90,
              color: Colors.grey.shade700,
            ),

            const SizedBox(height: 20),

             Text(

              "no_match".tr,

              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 12),

             Text(

              "match_will_be_available_here".tr,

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
