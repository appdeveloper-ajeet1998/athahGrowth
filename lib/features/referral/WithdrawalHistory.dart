import 'package:athah_growth/features/core/controller/referralController/referralController.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import '../../utils/utils.dart';

class Withdrawalhistory extends StatefulWidget {
  const Withdrawalhistory({super.key});

  @override
  State<Withdrawalhistory> createState() => _WithdrawalhistoryState();
}

class _WithdrawalhistoryState extends State<Withdrawalhistory> {
  ReferralController controller=Get.put(ReferralController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    controller.ReferralApi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),
      appBar: AppBar(
      elevation: 0,
      backgroundColor: const Color(0xff121212),
      title:  Text("wihrawal_history".tr,style: TextStyle(color: Colors.white),),
        iconTheme: const IconThemeData(
          color: Colors.white, // Changes the back arrow color to amber
        ),
    ),
     body:  Obx((){
       if(controller.withdrawalList.isEmpty){
         return  Center(
           child: Text(
               "no_withdrawal_found".tr,
             style: TextStyle(
               fontSize: 20,
               fontWeight: FontWeight.bold,
               color: Colors.white,
             ),
           ),
         );
       }

       return RefreshIndicator(
         onRefresh: () async {

           controller.ReferralApi();
           await Future.delayed(
               const Duration(seconds: 1));
           /// API Call

         },
         child: Expanded(
           child: ListView.builder(
             padding:
             const EdgeInsets.symmetric(
               horizontal: 20,
             ),
             itemCount: controller.withdrawalList.length,
             itemBuilder:
                 (context, index) {

               final withdrawal =
               controller.withdrawalList[index];
               return  _withdrawCard(
                 amount: "₹${withdrawal.amount.toString()}",
                 date: Utils.formatDate(withdrawal.createdAt),
                 status: withdrawal.status.toString(),
               );
             },
           ),
         ),
       );
     }),


    );
  }

  Widget _withdrawCard({
    required String amount,
    required String date,
    required String status,
  }) {

    Color color;

    IconData icon;

    switch (status) {

      case "completed":
        color = Colors.green;
        icon = Icons.check_circle;
        break;

      case "pending":
        color = Colors.orange;
        icon = Icons.access_time;
        break;

      default:
        color = Colors.red;
        icon = Icons.cancel;
    }

    return Container(
      padding: const EdgeInsets.all(18),

      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(20),
      ),

      child: Row(
        children: [

          CircleAvatar(
            radius: 24,
            backgroundColor: color.withOpacity(.15),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(width: 15),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  amount,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),

                const SizedBox(height: 5),

                Text(
                  date,
                  style: TextStyle(
                    color: Colors.grey.shade400,
                  ),
                ),
              ],
            ),
          ),

          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 14,
              vertical: 8,
            ),

            decoration: BoxDecoration(
              color: color.withOpacity(.12),
              borderRadius: BorderRadius.circular(30),
            ),

            child: Text(
              status,
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }
}
