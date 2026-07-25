import 'package:flutter/material.dart';
import 'appColors.dart';

class ServiceModel {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final String route;

  const ServiceModel({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.route,
  });
}

class DashboardServices {
  static List<ServiceModel> services = [

    ServiceModel(
      title: "Matrimonial",
      subtitle: "Find Your Match",
      icon: Icons.favorite_rounded,
      color: AppColors.matrimonial,
      route: "/matrimonial",
    ),

    ServiceModel(
      title: "Jobs",
      subtitle: "Career Growth",
      icon: Icons.work_rounded,
      color: AppColors.jobs,
      route: "/jobs",
    ),

    ServiceModel(
      title: "Advice",
      subtitle: "Expert Guidance",
      icon: Icons.psychology_rounded,
      color: AppColors.advice,
      route: "/advice",
    ),

    ServiceModel(
      title: "Marketplace",
      subtitle: "Buy & Sell",
      icon: Icons.shopping_bag_rounded,
      color: AppColors.marketplace,
      route: "/marketplace",
    ),

    ServiceModel(
      title: "Referral",
      subtitle: "Earn Rewards",
      icon: Icons.card_giftcard_rounded,
      color: AppColors.referral,
      route: "/referral",
    ),

    ServiceModel(
      title: "KYC",
      subtitle: "Verify Account",
      icon: Icons.verified_user_rounded,
      color: AppColors.kyc,
      route: "/kyc",
    ),
  ];
}