import 'package:athah_growth/utils/route_name.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:share_plus/share_plus.dart';

Widget profileCard({
  required BuildContext context,
  required String name,
  required String email,
  required String mobile,
  required String referralCode,
  required bool isKycVerified,
  String? image,
}) {
  return Container(
    margin: const EdgeInsets.symmetric(horizontal: 8),
    padding: const EdgeInsets.all(18),
    decoration: BoxDecoration(
      color: const Color(0xff1E1F25),
      borderRadius: BorderRadius.circular(22),
      border: Border.all(
        color: const Color(0xffD4AF37).withOpacity(.25),
      ),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(.35),
          blurRadius: 15,
          offset: const Offset(0, 8),
        ),
      ],
    ),
    child: Column(
      children: [

        /// Profile Image
        CircleAvatar(
          radius: 42,
          backgroundColor: const Color(0xffD4AF37),
          child: CircleAvatar(
            radius: 39,
            backgroundColor: Colors.grey.shade300,
            backgroundImage:
            image != null && image.isNotEmpty
                ? NetworkImage(image)
                : null,
            child: image == null || image.isEmpty
                ? const Icon(
              Icons.person,
              size: 45,
              color: Colors.black54,
            )
                : null,
          ),
        ),

        const SizedBox(height: 15),

        Text(
          name,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          email,
          style: const TextStyle(
            color: Colors.white70,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 5),

        Text(
          mobile,
          style: const TextStyle(
            color: Colors.white60,
            fontSize: 14,
          ),
        ),

        const SizedBox(height: 18),

        /// KYC Badge
        GestureDetector(
          onTap: (){
            if(!isKycVerified){
              Get.toNamed(RouteName.kycControllerScreen);
            }
          },
          child: Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 18,
              vertical: 8,
            ),
            decoration: BoxDecoration(
              color: isKycVerified
                  ? Colors.green.withOpacity(.15)
                  : Colors.red.withOpacity(.15),
              borderRadius: BorderRadius.circular(30),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [

                Icon(
                  isKycVerified
                      ? Icons.verified
                      : Icons.pending_actions,
                  color:
                  isKycVerified ? Colors.green : Colors.redAccent,
                  size: 18,
                ),

                const SizedBox(width: 8),

                Text(
                  isKycVerified
                      ? "kyc_verified".tr
                      : "kyc_pending".tr,
                  style: TextStyle(
                    color:
                    isKycVerified ? Colors.green : Colors.redAccent,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ),

        const SizedBox(height: 22),

        Container(
          padding: const EdgeInsets.all(15),
          decoration: BoxDecoration(
            color: const Color(0xff2A2C35),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [

               Text(
                "referral_code".tr,
                style: TextStyle(
                  color: Colors.white60,
                ),
              ),

              const SizedBox(height: 10),

              SelectableText(
                referralCode,
                style: const TextStyle(
                  color: Color(0xffD4AF37),
                  fontWeight: FontWeight.bold,
                  fontSize: 22,
                  letterSpacing: 2,
                ),
              ),

              const SizedBox(height: 15),

              Row(
                children: [

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Clipboard.setData(
                          ClipboardData(
                            text: referralCode,
                          ),
                        );

                        ScaffoldMessenger.of(context).showSnackBar(
                           SnackBar(
                            content:
                            Text("referral_code_copied".tr),
                          ),
                        );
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
                      icon: const Icon(Icons.copy),
                      label:  Text("copy".tr),
                    ),
                  ),

                  const SizedBox(width: 12),

                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Share.share(
                          "Join Athah Growth using my referral code: $referralCode",
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        Colors.blueGrey.shade700,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.share),
                      label:  Text("share".tr),
                    ),
                  ),
                ],
              )
            ],
          ),
        )
      ],
    ),
  );
}