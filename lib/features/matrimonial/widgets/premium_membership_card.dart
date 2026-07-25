import 'package:flutter/material.dart';

class PremiumMembershipCard extends StatelessWidget {
  final VoidCallback onUpgrade;

  const PremiumMembershipCard({
    super.key,
    required this.onUpgrade,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(24),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xffD4AF37),
            Color(0xffF7D774),
          ],
        ),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          Row(
            children: [

              Container(
                height: 52,
                width: 52,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                  BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.workspace_premium,
                  color: Colors.black,
                ),
              ),

              const SizedBox(width: 14),

              const Expanded(
                child: Text(
                  "Premium Membership",
                  style: TextStyle(
                    color: Colors.black,
                    fontSize: 20,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 20),

          _feature(
            Icons.favorite,
            "Unlimited Interests",
          ),

          _feature(
            Icons.visibility,
            "View Contact Details",
          ),

          _feature(
            Icons.trending_up,
            "Priority Visibility",
          ),

          _feature(
            Icons.verified,
            "Premium Badge",
          ),

          _feature(
            Icons.rocket_launch,
            "Profile Boost",
          ),

          const SizedBox(height: 22),

          SizedBox(
            width: double.infinity,
            height: 50,
            child: ElevatedButton(
              onPressed: onUpgrade,
              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                Colors.black,
                foregroundColor:
                Colors.white,
                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                      14),
                ),
              ),
              child: const Text(
                "Upgrade Now",
                style: TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _feature(
      IconData icon,
      String title,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(bottom: 12),
      child: Row(
        children: [

          Icon(
            icon,
            color: Colors.black,
            size: 20,
          ),

          const SizedBox(width: 10),

          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                color: Colors.black,
                fontWeight:
                FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}