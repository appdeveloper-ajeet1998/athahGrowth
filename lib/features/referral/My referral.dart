import 'package:athah_growth/features/core/controller/referralController/referralController.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';

class MyReferralsScreen extends StatefulWidget {
  const MyReferralsScreen({super.key});

  @override
  State<MyReferralsScreen> createState() =>
      _MyReferralsScreenState();
}

class _MyReferralsScreenState extends State<MyReferralsScreen> {

  ReferralController controller = Get.put(ReferralController());
  final TextEditingController amountController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();

  /// Replace these with API values later
  double walletBalance = 12450;
  double totalEarning = 28600;
  double totalWithdraw = 16150;

  int totalReferral = 32;

  void _showWithdrawBottomSheet() {
    amountController.clear();
    accountHolderController.clear();
    accountNumberController.clear();
    ifscController.clear();
    bankNameController.clear();

    Get.bottomSheet(

      Container(

        padding: const EdgeInsets.all(22),

        decoration: const BoxDecoration(

          color: Color(0xff1E1F25),

          borderRadius: BorderRadius.vertical(
            top: Radius.circular(30),
          ),
        ),

        child: SingleChildScrollView(

          child: Column(

            mainAxisSize: MainAxisSize.min,

            crossAxisAlignment: CrossAxisAlignment.start,

            children: [

              Center(
                child: Container(
                  width: 70,
                  height: 5,
                  decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
              ),

              const SizedBox(height: 20),

               Center(
                child: Text(
                  "withdraw_amount".tr,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 22,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              _withdrawField(
                controller: amountController,
                label: "withdraw_amount".tr,
                icon: Icons.currency_rupee,
                keyboardType: TextInputType.number,
              ),
              const SizedBox(height: 18),

              _withdrawField(
                controller: ifscController,
                label: "upi_id".tr,
                icon: Icons.code,
              ),
              const SizedBox(height: 18),

              _withdrawField(
                controller: accountHolderController,
                label: "receiver_name".tr,
                icon: Icons.person,
              ),





              const SizedBox(height: 30),

              SizedBox(

                width: double.infinity,
                height: 55,

                child: ElevatedButton(

                  style: ElevatedButton.styleFrom(

                    backgroundColor: const Color(0xffD4AF37),

                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),

                  onPressed: () {
                    if (amountController.text.isEmpty ||
                        accountHolderController.text.isEmpty ||
                        ifscController.text.isEmpty
                    ) {
                      Get.snackbar(
                        "Error",
                        "Please fill all details",
                        backgroundColor: Colors.red,
                        colorText: Colors.white,
                      );

                      return;
                    }

                    if(int.parse(controller.walletAmount.toString())>=int.parse(amountController.text)){
                      controller.WithdrawMoneyApi(int.parse(amountController.text), ifscController.text, accountHolderController.text);
                    }else{
                      Utils.showError("Insufficient wallet amount !");
                    }

                    /// CALL API HERE
                    ///
                    /// controller.withdrawRequestApi(
                    /// amount: amountController.text,
                    /// accountHolder: accountHolderController.text,
                    /// accountNumber: accountNumberController.text,
                    /// ifsc: ifscController.text,
                    /// bankName: bankNameController.text,
                    /// );

                  },

                  child:  Text(

                    "wihraw_request".tr,

                    style: TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 15),
            ],
          ),
        ),
      ),

      isScrollControlled: true,
    );
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        elevation: 0,
        centerTitle: true,
        iconTheme:IconThemeData(
          color: Colors.white
        ),

        title:  Text(
          "my_referral".tr,
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: RefreshIndicator(

        color: const Color(0xffD4AF37),

        onRefresh: () async {

         controller.ReferralApi();
         await Future.delayed(
             const Duration(seconds: 1));
          /// API Call

        },

        child: ListView(
          padding: const EdgeInsets.all(18),

          children: [

            ///=========================
            /// Wallet Card
            ///=========================

            Container(

                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(

                  borderRadius:
                  BorderRadius.circular(22),

                  gradient: const LinearGradient(

                    colors: [

                      Color(0xff2B2B2B),

                      Color(0xff1B1B1B),

                    ],

                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,

                  ),

                  border: Border.all(
                    color: const Color(0xffD4AF37),
                  ),

                  boxShadow: [

                    BoxShadow(
                      color: Colors.black.withOpacity(.35),
                      blurRadius: 12,
                      offset: const Offset(0, 6),
                    )

                  ],
                ),

                child: Obx(() {
                  return Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Row(

                        children: [

                          Container(

                            padding: const EdgeInsets.all(10),

                            decoration: BoxDecoration(

                              color: const Color(0xffD4AF37)
                                  .withOpacity(.15),

                              borderRadius:
                              BorderRadius.circular(12),

                            ),

                            child: const Icon(
                              Icons.account_balance_wallet,
                              color: Color(0xffD4AF37),
                            ),
                          ),

                          const SizedBox(width: 12),

                           Expanded(

                            child: Text(

                                "available_wallet_balance".tr,

                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          )
                        ],
                      ),

                      const SizedBox(height: 18),

                      Text(

                        "₹ ${controller.walletAmount.toString()}",

                        style: const TextStyle(

                          color: Color(0xffD4AF37),

                          fontSize: 34,

                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 25),

                      Row(

                        children: [

                          Expanded(

                            child: Container(

                              padding:
                              const EdgeInsets.all(14),

                              decoration: BoxDecoration(

                                color: Colors.white.withOpacity(.04),

                                borderRadius:
                                BorderRadius.circular(14),

                              ),

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                   Text(

                                    "total_earning".tr,

                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: 13,
                                    ),
                                  ),

                                  const SizedBox(height: 6),

                                  Text(

                                    "₹ ${controller.totalEarning.toString()}",

                                    style: const TextStyle(

                                      color: Colors.white,

                                      fontWeight:
                                      FontWeight.bold,

                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          const SizedBox(width: 15),

                          Expanded(

                            child: Container(

                              padding:
                              const EdgeInsets.all(14),

                              decoration: BoxDecoration(

                                color: Colors.white.withOpacity(.04),

                                borderRadius:
                                BorderRadius.circular(14),

                              ),

                              child: Column(

                                crossAxisAlignment:
                                CrossAxisAlignment.start,

                                children: [

                                   Text(

                                    "till_withdraw".tr,

                                    style: TextStyle(
                                      color: Colors.white60,
                                      fontSize: 13,
                                    ),
                                  ),

                                  const SizedBox(height: 6),
                                  Text(
                                    "₹ ${controller.totalWithdraw.toString()}",
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight:
                                      FontWeight.bold,

                                      fontSize: 18,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 25),

                      SizedBox(

                        width: double.infinity,

                        height: 52,

                        child: ElevatedButton.icon(

                          onPressed: () {
                            _showWithdrawBottomSheet();

                            /// Withdraw Screen/Dialog

                          },

                          style: ElevatedButton.styleFrom(

                            backgroundColor:
                            const Color(0xffD4AF37),

                            shape: RoundedRectangleBorder(

                              borderRadius:
                              BorderRadius.circular(15),

                            ),
                          ),

                          icon: const Icon(
                            Icons.account_balance,
                            color: Colors.black,
                          ),

                          label:  Text(

                            "withdraw_amount".tr,

                            style: TextStyle(

                              color: Colors.black,

                              fontWeight: FontWeight.bold,

                              fontSize: 16,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap:(){
                              Get.toNamed(RouteName.withdrawalHistoryScreen);
                  },
                            child: Text(
                              'wihrawal_history'.tr,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline,
                                decorationColor: Color(0xffD4AF37),       // Changes line color
                                decorationThickness: 1.0,           // Changes line thickness
                                // Dashed, dotted, wavy, or double
                              ),
                            ),
                          ),
                        ],
                      )
                    ],
                  );
                })
            ),

            const SizedBox(height: 25),

            ///=========================
            /// Total Referral
            ///=========================

            Obx(() {
              return Row(

                children: [

                  const Icon(
                    Icons.groups,
                    color: Color(0xffD4AF37),
                  ),

                  const SizedBox(width: 8),

                   Text(

                    "total_referral".tr,

                    style: TextStyle(

                      color: Colors.white,

                      fontWeight: FontWeight.bold,

                      fontSize: 18,
                    ),
                  ),

                  const Spacer(),

                  Container(

                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 7,
                    ),

                    decoration: BoxDecoration(

                      color: const Color(0xffD4AF37),

                      borderRadius:
                      BorderRadius.circular(20),

                    ),

                    child: Text(

                      controller.referralList.length.toString(),

                      style: const TextStyle(

                        color: Colors.black,

                        fontWeight: FontWeight.bold,

                      ),
                    ),
                  )
                ],
              );
            }),

            const SizedBox(height: 18),

            /// Referral List starts here in Part-2
            ///
            ///==============================
            /// Referral List
            ///==============================

            Obx(() {

              if(controller.referralList.isEmpty){
                return  Center(
                  child: Text(
                    "no_referral_found".tr,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                );
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: controller.referralList.length,
                // Replace with controller.referralList.length

                separatorBuilder: (_, __) =>
                const SizedBox(height: 14),

                itemBuilder: (context, index) {
                  final refrral =
                  controller.referralList[index];

                  /// Replace these dummy values with API data

                  Color statusColor;

                  IconData statusIcon;

                  switch (refrral.status.toString().toLowerCase()) {

                  case "approved":

                  statusColor = Colors.green;

                  statusIcon = Icons.verified;

                  break;

                  case "pending":

                  statusColor = Colors.orange;

                  statusIcon = Icons.schedule;

                  break;

                  default:

                  statusColor = Colors.red;

                  statusIcon = Icons.cancel;

                  }

                  Color packageColor;

                  switch (refrral.referredUser!.subscription.toString().toLowerCase()) {

                  case "annual":

                  packageColor = Colors.purple;

                  break;

                  case "monthly":

                  packageColor = const Color(0xffD4AF37);

                  break;

                  case "weekly":

                  packageColor = Colors.blueGrey;

                  break;

                    case "starter":

                      packageColor = Colors.grey;

                      break;

                  default:

                  packageColor = Colors.grey;

                  }

                  return Container(

                  padding: const EdgeInsets.all(15),

                  decoration: BoxDecoration(

                  color: const Color(0xff1E1F25),

                  borderRadius: BorderRadius.circular(18),

                  border: Border.all(
                  color: Colors.white10,
                  ),

                  boxShadow: [

                  BoxShadow(

                  color: Colors.black.withOpacity(.18),

                  blurRadius: 10,

                  offset: const Offset(0, 5),

                  )

                  ],
                  ),

                  child: Row(

                  children: [

                  ///=========================
                  /// Profile Image
                  ///=========================

                  Container(

                  decoration: BoxDecoration(

                  shape: BoxShape.circle,

                  border: Border.all(
                  color: const Color(0xffD4AF37),
                  width: 2,
                  ),

                  ),

                  child: CircleAvatar(

                  radius: 34,

                  backgroundColor: Colors.grey.shade300,

                  backgroundImage: NetworkImage("https://i.pravatar.cc/150?img=${index + 5}"),

                  ),
                  ),

                  const SizedBox(width: 15),

                  ///=========================
                  /// User Details
                  ///=========================

                  Expanded(

                  child: Column(

                  crossAxisAlignment:
                  CrossAxisAlignment.start,

                  children: [

                  Text(

                  refrral.referredUser!.fullName.toString(),

                  style: const TextStyle(

                  color: Colors.white,

                  fontWeight: FontWeight.bold,

                  fontSize: 17,

                  ),
                  ),

                  const SizedBox(height: 8),

                  Row(

                  children: [

                  const Icon(
                  Icons.phone,
                  color: Colors.white60,
                  size: 17,
                  ),

                  const SizedBox(width: 6),

                  Text(

                  refrral.referredUser!.mobile.toString(),

                  style: const TextStyle(

                  color: Colors.white70,

                  fontSize: 14,

                  ),
                  )
                  ],
                  ),

                  const SizedBox(height: 12),

                  Wrap(

                  spacing: 8,

                  runSpacing: 8,

                  children: [

                  ///=========================
                  /// KYC Badge
                  ///=========================

                  Container(

                  padding:
                  const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                  ),

                  decoration: BoxDecoration(

                  color: statusColor.withOpacity(.15),

                  borderRadius:
                  BorderRadius.circular(25),

                  ),

                  child: Row(

                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                  Icon(

                  statusIcon,

                  color: statusColor,

                  size: 15,

                  ),

                  const SizedBox(width: 5),

                  Text(

                  refrral.status.toString(),

                  style: TextStyle(

                  color: statusColor,

                  fontWeight:
                  FontWeight.bold,

                  fontSize: 11,

                  ),
                  ),
                  ],
                  ),
                  ),

                  ///=========================
                  /// Package Badge
                  ///=========================

                  Container(

                  padding:
                  const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                  ),

                  decoration: BoxDecoration(

                  color:
                  packageColor.withOpacity(.15),

                  borderRadius:
                  BorderRadius.circular(25),

                  ),

                  child: Row(

                  mainAxisSize:
                  MainAxisSize.min,

                  children: [

                  Icon(

                  Icons.workspace_premium,

                  color: refrral.referredUser!.isPremium == true ? packageColor : Colors.grey,

                  size: 15,

                  ),

                  const SizedBox(width: 5),

                  Text(
                  refrral.referredUser!.isPremium == true ? refrral.referredUser!.subscription.toString()
                      : "No Subscription",

                  style: TextStyle(

                  color: refrral.referredUser!.isPremium == true ? packageColor : Colors.white,

                  fontWeight:
                  FontWeight.bold,

                  fontSize: 11,

                  ),
                  ),
                  ],
                  ),
                  ),
                  ],
                  )
                  ],
                  ),
                  ),

                  ///=========================
                  /// Arrow
                  ///=========================

                  /* Container(

                        decoration: BoxDecoration(

                          color: Colors.white10,

                          borderRadius:
                          BorderRadius.circular(12),

                        ),

                        child: IconButton(

                          onPressed: () {

                            /// Referral Details Screen

                          },

                          icon: const Icon(

                            Icons.arrow_forward_ios,

                            color: Color(0xffD4AF37),

                            size: 18,

                          ),
                        ),
                      )*/
                  ],
                  ),
                  );
                },
              );
            }),


            const SizedBox(height: 25),
          ],
        ),
      ),
    );
  }

  Widget _withdrawField({

    required TextEditingController controller,

    required String label,

    required IconData icon,

    TextInputType keyboardType = TextInputType.text,

  }) {
    return TextField(

      controller: controller,

      keyboardType: keyboardType,

      style: const TextStyle(
        color: Colors.white,
      ),

      decoration: InputDecoration(

        filled: true,

        fillColor: const Color(0xff121212),

        prefixIcon: Icon(
          icon,
          color: const Color(0xffD4AF37),
        ),

        labelText: label,

        labelStyle: const TextStyle(
          color: Colors.white60,
        ),

        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),

        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(
            color: Color(0xffD4AF37),
          ),
        ),
      ),
    );
  }
}