import 'package:athah_growth/features/core/controller/matrimonyController/matrimonyProfileController.dart';
import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:athah_growth/features/matrimonial/widgets/continue_setup_card.dart';
import 'package:athah_growth/features/matrimonial/widgets/locked_matches_card.dart';
import 'package:athah_growth/features/matrimonial/widgets/matrimonial_header.dart';
import 'package:athah_growth/features/matrimonial/widgets/premium_membership_card.dart';
import 'package:athah_growth/features/matrimonial/widgets/profile_benefits_card.dart';
import 'package:athah_growth/features/matrimonial/widgets/profile_completion_card.dart';
import 'package:athah_growth/features/matrimonial/widgets/profile_stats_row.dart';
import 'package:athah_growth/features/matrimonial/widgets/section_tile.dart';
import 'package:athah_growth/features/matrimonial/widgets/verification_status_card.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';


class MatrimonialHomeScreen extends StatefulWidget {
  const MatrimonialHomeScreen({
    super.key,
  });

  @override
  State<MatrimonialHomeScreen> createState() => _MatrimonialHomeScreenState();
}

class _MatrimonialHomeScreenState extends State<MatrimonialHomeScreen> with WidgetsBindingObserver{
  MatrimonyProfileController controller=Get.put(MatrimonyProfileController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {

    });

    controller.progressApi();

  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      controller.progressApi(); // ✅ API CALL
    }
  }
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // ✅ END HERE
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    // Later these values will come from API
    final int completedSections = 1;
    final int totalSections = 5;

    final double progress =
        completedSections / totalSections;

    final int percentage =
    (progress * 100).toInt();

    return Scaffold(
      backgroundColor:
      AppColors.background,

      appBar: AppBar(
        iconTheme: IconThemeData(color: Colors.white),
        backgroundColor:
        AppColors.background,
        elevation: 0,
        centerTitle: true,
        title:  Text(
          "matrimonial".tr,
          style: TextStyle(color: Colors.white),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding:
          const EdgeInsets.all(20),
          child:
              Obx((){
                return  Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                    /// Header
                    const MatrimonialHeader(),

                    const SizedBox(height: 20),

                    /// Profile Completion
                    ProfileCompletionCard(
                      progress: controller.profile_percentage.value.toDouble(),
                      completedSections:
                      controller.completed_count.value,
                      totalSections:
                      totalSections,
                      onContinue: () {
                        // Open first incomplete screen
                      },
                    ),

                    const SizedBox(height: 20),

                    /// Statistics
                    ProfileStatsRow(
                      completed:
                      controller.completed_count.value,
                      pending:
                      controller.pending_count.value,
                      percentage:
                      controller.profile_percentage.value,
                    ),

                    const SizedBox(height: 30),

                     Text(
                      "profile_section".tr,
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// Personal Details
                    ProfileSectionTile(
                      title:
                      "personal_details".tr,
                      subtitle:
                      "basic_profile_information".tr,
                      icon:
                      Icons.person_outline,
                      completed: controller.personal_completed.value,
                      onTap: () {
                        Get.toNamed(RouteName.personalDetailsScreen);
                        // Open PersonalDetailsScreen
                      },
                    ),

                    /// Education
                  /*  ProfileSectionTile(
                      title: "Education",
                      subtitle:
                      "Academic information",
                      icon:
                      Icons.school_outlined,
                      completed: false,
                      onTap: () {
                        Get.toNamed(RouteName.educationScreen);
                        // Open EducationScreen
                      },
                    ),*/

                    /// Career
                    ProfileSectionTile(
                      title: "career".tr,
                      subtitle:
                      "occupation_and_income".tr,
                      icon:
                      Icons.work_outline,
                      completed: controller.career_completed.value,
                      onTap: () {
                        Get.toNamed(RouteName.careerScreen);
                        // Open CareerScreen
                      },
                    ),

                    /// Personality
                    ProfileSectionTile(
                      title:
                      "personality_and_lifestyle".tr,
                      subtitle:
                      "hobbies_and_interest".tr,
                      icon:
                      Icons.favorite_border,
                      completed: controller.lifesyle_completed.value,
                      onTap: () {
                        Get.toNamed(RouteName.prsonalityScreen);
                        // Open PersonalityScreen
                      },
                    ),

                    /// Photos
                    ProfileSectionTile(
                      title:
                      "photos_and_gallery".tr,
                      subtitle:
                      "upload_profile_photos".tr,
                      icon:
                      Icons.photo_library,
                      completed: controller.photos_completed.value,
                      onTap: () {
                        Get.toNamed(RouteName.photosScreen);
                        // Open PhotosScreen
                      },
                    ),

                    /// Verification
                    ProfileSectionTile(
                      title:
                      "verification".tr,
                      subtitle:
                      "verify_your_profiles".tr,
                      icon:
                      Icons.verified_user,
                      completed: controller.doc_completed.value,
                      onTap: () {
                        Get.toNamed(RouteName.verificationScreen);
                        // Open VerificationScreen
                      },
                    ),

                    const SizedBox(height: 20),

                    /// Verification Status
                    VerificationStatusCard(
                      isVerified: controller.verification_completed.value,
                      onTap: () {},
                    ),

                    const SizedBox(height: 20),

                    /// Benefits
                    const ProfileBenefitsCard(),


                    const SizedBox(height: 40),
                  ],
                );
              })

        ),
      ),
    );
  }
}