import 'dart:ui';
import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'appColors.dart';


class PremiumBottomNav extends StatelessWidget {
  final int selectedIndex;
  final Function(int) onItemTapped;
  final VoidCallback onCenterTap;

  const PremiumBottomNav({
    super.key,
    required this.selectedIndex,
    required this.onItemTapped,
    required this.onCenterTap,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: Stack(
        clipBehavior: Clip.none,
        alignment: Alignment.bottomCenter,
        children: [

          /// Bottom Bar
          Positioned(
            bottom: 0,
            left: 16,
            right: 16,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(30),
              child: BackdropFilter(
                filter: ImageFilter.blur(
                  sigmaX: 20,
                  sigmaY: 20,
                ),
                child: Container(
                  height: 72,
                  decoration: BoxDecoration(
                    color: AppColors.card.withOpacity(.95),
                    borderRadius:
                    BorderRadius.circular(30),
                    border: Border.all(
                      color: AppColors.primaryGold
                          .withOpacity(.12),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black
                            .withOpacity(.35),
                        blurRadius: 25,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [

                      Expanded(
                        child: _NavItem(
                          index: 0,
                          selectedIndex:
                          selectedIndex,
                          icon: Icons.work,
                          title: "career".tr,
                          onTap: onItemTapped,
                        ),
                      ),

                      Expanded(
                        child: _NavItem(
                          index: 1,
                          selectedIndex:
                          selectedIndex,
                          icon: Icons.shopping_cart,
                          title: "marketplace".tr,
                          onTap: onItemTapped,
                        ),
                      ),

                      const SizedBox(width: 70),

                      Expanded(
                        child: _NavItem(
                          index: 3,
                          selectedIndex:
                          selectedIndex,
                          icon:
                          Icons.school_rounded,
                          title: "expert_advice".tr,
                          onTap: onItemTapped,
                        ),
                      ),

                      Expanded(
                        child: _NavItem(
                          index: 4,
                          selectedIndex:
                          selectedIndex,
                          icon: Icons.person_rounded,
                          title: "profile".tr,
                          onTap: onItemTapped,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),

          /// Floating Center Button
          Positioned(
            top: -4,
            child: GestureDetector(
              onTap: () {
                onItemTapped(2); // <-- select center tab
                onCenterTap();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                height: 70,
                width: 70,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,

                  gradient: selectedIndex == 2
                      ? AppColors.premiumGradient
                      : LinearGradient(
                    colors: [
                      AppColors.card,
                      AppColors.card,
                    ],
                  ),

                  border: Border.all(
                    color: selectedIndex == 2
                        ? AppColors.primaryGold
                        : Colors.grey.shade700,
                    width: 2,
                  ),

                  boxShadow: selectedIndex == 2
                      ? [
                    BoxShadow(
                      color: AppColors.primaryGold
                          .withOpacity(.35),
                      blurRadius: 25,
                      spreadRadius: 2,
                    ),
                  ]
                      : [],
                ),
                child: Icon(
                  Icons.favorite,
                  color: selectedIndex == 2
                      ? Colors.white
                      : Colors.grey,
                  size: 34,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final int index;
  final int selectedIndex;
  final IconData icon;
  final String title;
  final Function(int) onTap;

  const _NavItem({
    required this.index,
    required this.selectedIndex,
    required this.icon,
    required this.title,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    final bool isSelected =
        selectedIndex == index;

    return GestureDetector(
      onTap: () => onTap(index),
      child: AnimatedContainer(
        duration:
        const Duration(milliseconds: 250),
        curve: Curves.easeOut,
        child: Column(
          mainAxisAlignment:
          MainAxisAlignment.center,
          children: [

            AnimatedContainer(
              duration: const Duration(
                milliseconds: 250,
              ),
              height: 4,
              width: isSelected ? 22 : 0,
              margin:
              const EdgeInsets.only(bottom: 6),
              decoration: BoxDecoration(
                color: AppColors.primaryGold,
                borderRadius:
                BorderRadius.circular(10),
              ),
            ),

            AnimatedScale(
              scale: isSelected ? 1.15 : 1,
              duration: const Duration(
                milliseconds: 250,
              ),
              child: Icon(
                icon,
                color: isSelected
                    ? AppColors.primaryGold
                    : Colors.grey,
                size: 25,
              ),
            ),

            const SizedBox(height: 4),

            AnimatedDefaultTextStyle(
              duration: const Duration(
                milliseconds: 250,
              ),
              style: TextStyle(
                color: isSelected
                    ? AppColors.primaryGold
                    : Colors.grey,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
              child: SizedBox(
                width: 65,
                child: AutoSizeText(
                  title,
                  maxLines: 1,
                  minFontSize: 8,
                  maxFontSize: 11,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                ),
              )
            ),
          ],
        ),
      ),
    );
  }
}