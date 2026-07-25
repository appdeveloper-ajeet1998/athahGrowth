import 'package:athah_growth/features/Exepert%20Advice/expert_categories_screen.dart';
import 'package:athah_growth/features/dashboard_screen/premium_bottom_nav.dart';
import 'package:athah_growth/features/dashboard_screen/service_card.dart';
import 'package:athah_growth/features/dashboard_screen/service_model.dart';
import 'package:athah_growth/features/jobs/career_screen.dart';
import 'package:athah_growth/features/matrimonial/career_screen.dart';
import 'package:athah_growth/features/matrimonial/education_screen.dart';
import 'package:athah_growth/features/matrimonial/partner_dashboard/home_screen.dart';
import 'package:athah_growth/features/matrimonial/personal_details_screen.dart';
import 'package:athah_growth/features/matrimonial/photos_screen.dart';
import 'package:athah_growth/features/profile/profile_screen.dart';
import 'package:athah_growth/utils/approutes.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../buy & sell/marketplace_screen.dart';
import 'appColors.dart';
import 'elite_membership_card.dart';
import 'featured_carousel.dart';



class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() =>
      _DashboardScreenState();
}

class _DashboardScreenState
    extends State<DashboardScreen> {

  int selectedIndex = 2;
  bool isFabOpen = false;

  final List<Widget> screens = [
    const CareerHome(),
    const MarketplaceScreen(),
    const HomeScreen(),
    const ExpertCategoriesScreen(),
    const ProfileScreen(),
  ];


  @override
  Widget build(BuildContext context) {

    return Stack(
      children: [
        Scaffold(
          backgroundColor:
          AppColors.background,

          extendBody: true,

          body: IndexedStack(
            index: selectedIndex,
            children: const [
              CareerHome(),
              MarketplaceScreen(),
              HomeScreen(),
              ExpertCategoriesScreen(),
              ProfileScreen(),
            ],
          ),

          bottomNavigationBar:
          SafeArea(
            top: false,
            child: PremiumBottomNav(
              selectedIndex:
              selectedIndex,
            
              onItemTapped:
                  (index) {
                setState(() {
                  selectedIndex =
                      index;
                });
              },
            
              onCenterTap: () {
            
              },
            ),
          ),
        ),

        Positioned(
          bottom: 90,
          right: 20,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [

              if (isFabOpen) ...[

                _fabMenuItem(
                  icon: Icons.work_outline,
                  title: "post_job".tr,
                  onTap: () {
                    Get.toNamed(
                      RouteName.addJobScreen,
                    );
                  },
                ),

                const SizedBox(height: 12),

                _fabMenuItem(
                  icon: Icons.sell_outlined,
                  title: "sell_product".tr,
                  onTap: () {
                    Get.toNamed(
                      RouteName.sellProductScreen,
                    );
                  },
                ),

                const SizedBox(height: 12),

                _fabMenuItem(
                  icon: Icons.support_agent,
                  title: "become_expert".tr,
                  onTap: () {
                    Get.toNamed(
                      RouteName.becomeExpertScreen,
                    );
                  },
                ),
                const SizedBox(height: 12),

                _fabMenuItem(
                  icon: Icons.favorite_border,
                  title: "create_matrimonial_profile".tr,
                  onTap: () {
                    Get.toNamed(
                      RouteName.matrimonialHomeScreen,
                    );
                  },
                ),

                const SizedBox(height: 15),
              ],

              FloatingActionButton(
                backgroundColor:
                AppColors.success,

                onPressed: () {
                  setState(() {
                    isFabOpen = !isFabOpen;
                  });
                },

                child: AnimatedRotation(
                  duration:
                  const Duration(milliseconds: 250),
                  turns: isFabOpen ? .125 : 0,
                  child: const Icon(
                    Icons.add,
                    color: Colors.black,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

}

Widget _fabMenuItem({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return GestureDetector(
    onTap: onTap,

    child: Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),

      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: const LinearGradient(
          colors: [
            Color(0xff2B2B2B),
            Color(0xff1E1F25),
          ],
        ),
        border: Border.all(
          color: Color(0xFFD4AF37),
        ),
      ),

      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            color: const Color(0xFFD4AF37),
            size: 20,
          ),

          const SizedBox(width: 8),

          Text(
            textAlign: TextAlign.center,
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              decoration: TextDecoration.none

            ),
          ),
        ],
      ),
    ),
  );
}

