import 'package:athah_growth/features/dashboard_screen/appColors.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class ProfileStatsRow extends StatelessWidget {
  final int completed;
  final int pending;
  final int percentage;

  const ProfileStatsRow({
    super.key,
    required this.completed,
    required this.pending,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [

        Expanded(
          child: _statCard(
            icon: Icons.check_circle,
            title: completed.toString(),
            subtitle: "completed".tr,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _statCard(
            icon: Icons.pending_actions,
            title: pending.toString(),
            subtitle: "pending".tr,
          ),
        ),

        const SizedBox(width: 12),

        Expanded(
          child: _statCard(
            icon: Icons.insights,
            title: "$percentage%",
            subtitle: "profile".tr,
          ),
        ),
      ],
    );
  }

  Widget _statCard({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: AppColors.primaryGold
              .withOpacity(.12),
        ),
      ),
      child: Column(
        children: [

          Icon(
            icon,
            color: AppColors.primaryGold,
            size: 24,
          ),

          const SizedBox(height: 10),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            subtitle,
            style: TextStyle(
              color: Colors.white.withOpacity(.7),
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}