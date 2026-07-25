import 'package:athah_growth/features/core/controller/profileController/profileController.dart';
import 'package:athah_growth/features/profile/kyc.dart';
import 'package:athah_growth/features/profile/profileCard.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen>
    with WidgetsBindingObserver {
  ProfileController controller = Get.put(ProfileController());

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {});

    controller.userProfileApi();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      controller.userProfileApi(); // ✅ API CALL
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this); // ✅ END HERE
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        title:  Text(
          "my_profile".tr,
          style: TextStyle(
            fontSize: 20,
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(10),
        child: Column(
          children: [
            Obx(() {
              return profileCard(
                context: context,
                name: controller.fullName.toString(),
                email: controller.emailId.toString(),
                mobile: controller.mobileNo.toString(),
                referralCode: controller.referralCode.toString(),
                isKycVerified: controller.kycStatus.value,
                image: controller.profileImage.toString(), // optional
              );
            }),

            const SizedBox(height: 20),

            // kycBanner(),
            const SizedBox(height: 20),

            /// SUBSCRIPTION CARD
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [Color(0xffD4AF37), Color(0xffB8860B)],
                ),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                   Text(
                    "premium_membership".tr,
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(height: 8),

                   Text(
                    "unlock_unlimited".tr,
                    style: TextStyle(color: Colors.black87),
                  ),

                  const SizedBox(height: 15),

                  ElevatedButton(
                    onPressed: () {
                      Get.toNamed(RouteName.subscriptionScreen);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: const Color(0xffD4AF37),
                    ),
                    child:  Text("upgrade_now".tr),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            _menuTile(Icons.language, "language".tr),
            _menuTile(Icons.interests, "receive_interest".tr),
            _menuTile(Icons.interests, "sent_interest".tr),
            _menuTile(Icons.interests, "my_matches".tr),
            _menuTile(Icons.business_center_rounded, "applied_job".tr),
            _menuTile(Icons.bookmark_add, "saved_job".tr),

            _menuTile(Icons.list, "my_product_listing".tr),
            _menuTile(Icons.mobile_screen_share_sharp, "my_referral".tr),
            _menuTile(Icons.people, "my_experts".tr),

          //  _menuTile(Icons.people, "Advice Session Booking"),
            _menuTile(Icons.savings, "investment".tr),
            _menuTile(Icons.notifications, "notifications".tr),
            _menuTile(Icons.emergency_share_sharp, "service_helpline".tr),

            _menuTile(Icons.lock, "privacy_and_security".tr),

            _menuTile(Icons.support_agent, "help_and_support".tr),

            _menuTile(Icons.logout, "logout".tr),

            const SizedBox(height: 120),
          ],
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Text(
          title,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _statsGrid(List<_StatItem> items) {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisExtent: 90,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
      ),
      itemBuilder: (_, index) {
        return Container(
          decoration: BoxDecoration(
            color: const Color(0xff1E1F25),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                items[index].value,
                style: const TextStyle(
                  color: Color(0xffD4AF37),
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 5),

              Text(
                items[index].title,
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white70, fontSize: 12),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _menuTile(IconData icon, String title) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xffD4AF37)),
        title: Text(title, style: const TextStyle(color: Colors.white)),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Colors.white54,
        ),
        onTap: () {
          if (title == "logout".tr) {
            Utils.showLogoutPopup();
          } else if (title == "my_referral".tr) {
            Get.toNamed(RouteName.myReferralScreen);
          }else if(title=="receive_interest".tr){
            Get.toNamed(RouteName.receiveInterestScreen);
          }else if(title=="sent_interest".tr){
            Get.toNamed(RouteName.sentInterestScreen);
          }else if(title=="my_matches".tr){
            Get.toNamed(RouteName.myMatchesScreen);
          }else if(title=="applied_job".tr){
            Get.toNamed(RouteName.appliedJobScreen);
          }
          else if(title=="saved_job".tr){
            Get.toNamed(RouteName.savedjobScreen);
          }/*else if(title=="Advice Session Booking"){
            Get.toNamed(RouteName.bookedSessionScreen);
          }*/
          else if(title=="my_product_listing".tr){
            Get.toNamed(RouteName.myProductListingScreen);
          }else if(title=="notifications".tr){
            Get.toNamed(RouteName.notificaionScreen);
          }else if(title=="language".tr){
            Get.toNamed(RouteName.languageSelectionScreen);
          }else if(title=="service_helpline".tr){
            Get.toNamed(RouteName.helpLinesScreen);
          }else if(title=="my_experts".tr){
            Get.toNamed(RouteName.expertListScreen);
          }else if(title=="investment".tr){
            Get.toNamed(RouteName.investmentScreen);
          }
        },
      ),
    );
  }
}

class _StatItem {
  final String title;
  final String value;

  _StatItem(this.title, this.value);
}
