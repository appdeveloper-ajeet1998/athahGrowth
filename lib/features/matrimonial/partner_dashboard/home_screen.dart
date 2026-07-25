import 'dart:ffi';

import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyFilterBottomsheet.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/partner_card.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/recently_joined_card.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'filter_chip_widget.dart';



class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  MatchesController controller=Get.put(MatchesController());

  int selectedFilter = 0;

  final List<String> filters = [
    "All",
    "Verified",
    "Premium",
    "Nearby",
    "Recent",
  ];

  bool profileCompleted = false;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.matchesApi("all");
  }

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
                children: [
                  Row(
                    children: [

                      Container(
                        height: 55,
                        width: 55,
                        decoration:
                        BoxDecoration(
                          borderRadius:
                          BorderRadius
                              .circular(
                              18),
                          gradient:
                          const LinearGradient(
                            colors: [
                              Color(
                                  0xffD4AF37),
                              Color(
                                  0xffF7D774),
                            ],
                          ),
                        ),
                        child: const Icon(
                          Icons.favorite,
                          color:
                          Colors.black,
                        ),
                      ),

                      const SizedBox(
                          width: 12),

                       Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            Text(
                              "welcome_back".tr,
                              style:
                              TextStyle(
                                color:
                                Colors
                                    .white60,
                              ),
                            ),

                            SizedBox(
                                height:
                                4),

                            Text(
                              "find_your_perfect_match".tr,
                              style:
                              TextStyle(
                                color:
                                Colors
                                    .white,
                                fontSize:
                                20,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      GestureDetector(
                        onTap: (){
                          Get.toNamed(RouteName.notificaionScreen);
                        },
                        child: Container(
                          height: 48,
                          width: 48,
                          decoration:
                          BoxDecoration(
                            color:
                            const Color(
                                0xff1E1F25),
                            borderRadius:
                            BorderRadius
                                .circular(
                                14),
                          ),
                          child: const Icon(
                            Icons.notifications,
                            color:
                            Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(
                      height: 10),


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
                            onChanged: controller.searchMatch,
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
                              hintText: "search_matches".tr,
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
                            MatrimonyFilterBottomSheet(),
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

            /// FILTERS
            SizedBox(
              height: 40,
              child: ListView.builder(
                scrollDirection:
                Axis.horizontal,
                padding:
                const EdgeInsets.symmetric(
                  horizontal: 20,
                ),
                itemCount:
                filters.length,
                itemBuilder:
                    (context, index) {

                  return FilterChipWidget(
                    title:
                    filters[index],
                    selected:
                    selectedFilter ==
                        index,
                    onTap: () {
                      setState(() {
                        selectedFilter =
                            index;
                      });
                      if(index ==0){
                        controller.matchesApi("all");
                      }else if(index==1){
                        controller.matchesApi("verified");
                      }else if(index==2){
                        controller.matchesApi("premium");
                      }else if(index==3){
                        controller.matchesApi("nearby");
                      }else if(index==4){
                        controller.matchesApi("recent");
                      }
                    },
                  );
                },
              ),
            ),

            const SizedBox(height: 10),
            Obx((){
             return Expanded(
                child: RefreshIndicator(
                  onRefresh: () async {
                    if(selectedFilter ==0){
                      controller.matchesApi("all");
                    }else if(selectedFilter==1){
                      controller.matchesApi("verified");
                    }else if(selectedFilter==2){
                      controller.matchesApi("premium");
                    }else if(selectedFilter==3){
                      controller.matchesApi("nearby");
                    }else if(selectedFilter==4){
                      controller.matchesApi("recent");
                    }


                  },
                  child: controller.isLoading.value
                  ? const Center(
                    child: CircularProgressIndicator(),
                  )
                  : controller.matchesList.isEmpty
                  ? LayoutBuilder(
                    builder: (context, constraints) {
                      return SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        child: SizedBox(
                          height: constraints.maxHeight,
                          child:  Center(
                            child: Text(
                              "no_profile_found".tr,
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
                 : ListView(
                    children: [

                      /// Recently Joined Title
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Row(
                          children: [

                             Expanded(
                               child: AutoSizeText(
                                "recently_joined".tr,
                                minFontSize: 15,
                                maxFontSize: 17,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                                                           ),
                             ),

                            const Spacer(),

                            TextButton(
                              onPressed: () {
                                Get.toNamed(RouteName.allProfileScreen);
                              },
                              child:  AutoSizeText(
                                "view_all".tr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: TextStyle(
                                  color: Color(0xffD4AF37),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 10),

                      /// Horizontal Recently Joined
                      SizedBox(
                        height: 220,
                        child: ListView.builder(
                          scrollDirection: Axis.horizontal,
                          itemCount: controller.matchesList.length,
                          itemBuilder: (context, index) {
                            var item=controller.matchesList[index];
                            return  RecentlyJoinedCard(
                              name: item.fullName.toString(),
                              image: item.profile!.selfie !=null
                                  ? item.profile!.selfie.toString()
                                  : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                              location: item.profile!.currentCity.toString(),
                              age: item.profile!.dateOfBirth != null ?  item.profile!.dateOfBirth.toString() : "1998-07-15",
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

                      const SizedBox(height: 20),

                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                        ),
                        child: Row(
                          children: [

                            Expanded(
                              child: AutoSizeText(
                                "recommended_atches".tr,
                                maxLines: 1,
                                minFontSize: 15,
                                maxFontSize: 17,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),

                            const SizedBox(width: 8),

                            TextButton(
                              onPressed: () {
                                Get.toNamed(RouteName.allProfileScreen);
                              },
                              child: Text(
                                "view_all".tr,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(
                                  color: Color(0xffD4AF37),
                                ),
                              ),
                            ),
                          ],
                        )
                      ),

                      /// Recommended Matches Title


                      const SizedBox(height: 15),

                      /// Recommended Matches
                      ListView.builder(
                        shrinkWrap: true,
                        physics:
                        const NeverScrollableScrollPhysics(),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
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


                    ],
                  ),
                ),
              );
            }),

          ],
        ),
      ),
    );
  }

  void _handleProtectedAction(
      BuildContext context,
      ) {

    if (profileCompleted) {

      /// Open Chat / Call / Interest API

    } else {

      Get.toNamed(RouteName.matrimonialHomeScreen);

    }
  }
}