import 'package:athah_growth/features/core/controller/matrimonyController/MatchesController.dart';
import 'package:athah_growth/features/core/controller/matrimonyController/matchDetailsController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../../utils/utils.dart';
import '../../core/model/mtchesListResponse/matchesListResponse.dart';

class PartnerProfileScreen extends StatefulWidget {
  const PartnerProfileScreen({super.key});

  @override
  State<PartnerProfileScreen> createState() => _PartnerProfileScreenState();

  static Widget _sectionTitle(
      String title,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 18,
          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }

  static Widget _infoTile(
      String title,
      String value,
      ) {
    return Container(
      margin:
      const EdgeInsets.only(bottom: 10),
      padding:
      const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(16),
      ),
      child: Row(
        children: [

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.white60,
              ),
            ),
          ),

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _PartnerProfileScreenState extends State<PartnerProfileScreen> {

  MatchDetailsController controller=Get.put(MatchDetailsController());
  MatchesController mController=Get.put(MatchesController());
  String from="";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    final args = Get.arguments;
    from=args["from"];

    controller.matchApi(args["matchId"]);
  }

  @override
  Widget build(BuildContext context) {
   // final Matches match = Get.arguments["match"];
    return Obx((){

      if (controller.isLoading.value) {
        return const Center(
          child: CircularProgressIndicator(),
        );

      }

      final match = controller.userDetails.value;
      return Scaffold(
        backgroundColor: const Color(0xff121212),

        body: CustomScrollView(
          slivers: [

            /// APP BAR IMAGE
            SliverAppBar(
              expandedHeight: 420,
              pinned: true,
              backgroundColor: const Color(0xff121212),

              flexibleSpace: FlexibleSpaceBar(
                background: Stack(
                  fit: StackFit.expand,
                  children: [

                    GestureDetector(
                      onTap:(){
                        Utils.showImagePreview(context,  match!.profile!.selfie !=null
                            ? match.profile!.selfie.toString()
                            : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",);
                      },
                      child: Image.network(
                        match!.profile!.selfie !=null
                            ? match.profile!.selfie.toString()
                            : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",
                        fit: BoxFit.cover,
                      ),
                    ),

                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Color(0xff121212),
                          ],
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 25,
                      left: 20,
                      child: Column(
                        crossAxisAlignment:
                        CrossAxisAlignment.start,
                        children: [

                          Container(
                            padding:
                            const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 8,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xffD4AF37),
                              borderRadius:
                              BorderRadius.circular(25),
                            ),
                            child: const Text(
                              "92% Match",
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight:
                                FontWeight.bold,
                              ),
                            ),
                          ),

                          const SizedBox(height: 12),

                          Text(
                            match.fullName.toString(),
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight:
                              FontWeight.bold,
                            ),
                          ),

                          const SizedBox(height: 4),

                          Text(
                            match.profile!.dateOfBirth !=null ? Utils.calculateAge(match.profile!.dateOfBirth.toString())+" yrs"+ " • " +match.profile!.currentCity.toString()
                                : "25 yrs • Mumbai",
                            style: TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// CONTENT
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    /// VERIFIED
                    ///
                    if(match.profile!.isVerifiedBadge==true)
                      Container(
                        padding:
                        const EdgeInsets.symmetric(
                          horizontal: 14,
                          vertical: 8,
                        ),
                        decoration: BoxDecoration(
                          color:
                          Colors.green.withOpacity(.15),
                          borderRadius:
                          BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [

                            Icon(
                              Icons.verified,
                              color: Colors.green,
                            ),

                            SizedBox(width: 8),

                            Text(
                              "Verified Profile",
                              style: TextStyle(
                                color: Colors.green,
                                fontWeight:
                                FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),

                    const SizedBox(height: 25),

                    /// ABOUT
                    Text(
                      "about_me".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      match.profile!.aboutMe.toString(),
                      style: TextStyle(
                        color: Colors.white70,
                        height: 1.6,
                      ),
                    ),

                    const SizedBox(height: 25),

                    PartnerProfileScreen._sectionTitle("basic_information".tr),

                    PartnerProfileScreen._infoTile(
                      "religion".tr,
                      match.profile!.religion.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "height".tr,
                      match.profile!.height.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "marital_status".tr,
                      match.profile!.maritalStatus.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "mother_tongue".tr,
                      match.profile!.languagesKnown.toString(),
                    ),

                    const SizedBox(height: 25),

                    PartnerProfileScreen._sectionTitle("education".tr),

                    PartnerProfileScreen._infoTile(
                      "highest_education".tr,
                      match.profile!.degree.toString(),
                    ),

                    // _infoTile(
                    //   "College",
                    //   match.profile!.d.toString(),
                    // ),

                    const SizedBox(height: 25),

                    PartnerProfileScreen._sectionTitle("career".tr),

                    PartnerProfileScreen._infoTile(
                      "occupation".tr,
                      match.profile!.occupation.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "company".tr,
                      match.profile!.companyName.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "income".tr,
                      match.profile!.income.toString(),
                    ),

                    const SizedBox(height: 25),

                    PartnerProfileScreen._sectionTitle("lifestyle".tr),

                    PartnerProfileScreen._infoTile(
                      "diet".tr,
                      match.profile!.dietPreference.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "smoking".tr,
                      match.profile!.smoking.toString(),
                    ),

                    PartnerProfileScreen._infoTile(
                      "Drinking",
                      match.profile!.drinking.toString(),
                    ),

                    /* const SizedBox(height: 25),

                  _sectionTitle("Family Details"),

                  _infoTile(
                    "Father",
                    "Businessman",
                  ),

                  _infoTile(
                    "Mother",
                    "Homemaker",
                  ),

                  _infoTile(
                    "Siblings",
                    "1 Brother",
                  ),*/

                    const SizedBox(height: 25),

                    PartnerProfileScreen._sectionTitle("gallery".tr),

                    const SizedBox(height: 10),

                    SizedBox(
                      height: 120,
                      child: ListView.builder(
                        scrollDirection:
                        Axis.horizontal,
                        itemCount: match.profile!.gallery!.length,
                        itemBuilder:
                            (context, index) {
                          var item=match.profile!.gallery![index];
                          return GestureDetector(
                            onTap: (){
                              Utils.showImagePreview(context,  item !=null
                                  ? item
                                  : "https://images.unsplash.com/photo-1494790108377-be9c29b29330", );
                            },
                            child: Container(
                              width: 100,
                              margin:
                              EdgeInsets.only(
                                right: 10,
                              ),
                              decoration:
                              BoxDecoration(
                                borderRadius:
                                BorderRadius
                                    .circular(
                                    16),
                                image: DecorationImage(
                                  image: NetworkImage(
                                    item !=null
                                        ? item
                                        : "https://images.unsplash.com/photo-1494790108377-be9c29b29330",                              ),
                                  fit:
                                  BoxFit.cover,
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),

                    const SizedBox(height: 30),

                    if(from=="matches")
                    Row(
                      children: [

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              mController.profileStausApi("interest",match.id.toString(),match.mobile.toString());

                            },
                            icon: const Icon(
                              Icons.favorite,
                            ),
                            label:  Text(
                              "interest".tr,
                            ),
                            style:
                            ElevatedButton.styleFrom(
                              backgroundColor:
                              const Color(
                                  0xffD4AF37),
                              foregroundColor:
                              Colors.black,
                            ),
                          ),
                        ),

                        const SizedBox(width: 10),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: () {
                              mController.profileStausApi("chat",match.id.toString(),match.mobile.toString());

                            },
                            icon:
                            const Icon(Icons.chat),
                            label:
                             Text("chat".tr),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    if(from=="matches")
                    SizedBox(
                      width: double.infinity,
                      child:
                      OutlinedButton.icon(
                        onPressed: () {
                          mController.profileStausApi("call",match.id.toString(),match.mobile.toString());

                        },
                        icon:
                        const Icon(Icons.call),
                        label:
                         Text("call".tr),
                      ),
                    ),

                    const SizedBox(height: 40),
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