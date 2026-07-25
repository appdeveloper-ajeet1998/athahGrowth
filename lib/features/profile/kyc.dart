import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

Widget kycBanner() {
  return Container(
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [
          Color(0xff2A2A2A),
          Color(0xff1A1A1A),
        ],
      ),
      borderRadius: BorderRadius.circular(24),
      border: Border.all(
        color: const Color(0xffD4AF37),
        width: 1,
      ),
    ),
    child: Row(
      children: [

        Container(
          height: 60,
          width: 60,
          decoration: BoxDecoration(
            color: const Color(0xffD4AF37)
                .withOpacity(.15),
            shape: BoxShape.circle,
          ),
          child: const Icon(
            Icons.verified_user,
            color: Color(0xffD4AF37),
            size: 32,
          ),
        ),

        const SizedBox(width: 15),

        Expanded(
          child: Column(
            crossAxisAlignment:
            CrossAxisAlignment.start,
            children: [

               Text(
                "complete_kyc_verification".tr,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                "verify_your_identity_to_unlock".tr,
                style: TextStyle(
                  color: Colors.white.withOpacity(.7),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),

        ElevatedButton(
          onPressed: () {
            Get.toNamed(RouteName.kycControllerScreen);
            /// Navigate KYC Screen
          },
          style: ElevatedButton.styleFrom(
            backgroundColor:
            const Color(0xffD4AF37),
            foregroundColor: Colors.black,
            shape: RoundedRectangleBorder(
              borderRadius:
              BorderRadius.circular(12),
            ),
          ),
          child:  Text(
            "verify".tr,
          ),
        ),
      ],
    ),
  );
}