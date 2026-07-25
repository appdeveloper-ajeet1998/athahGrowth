import 'package:athah_growth/features/core/controller/profileController/profileController.dart';
import 'package:athah_growth/features/core/controller/referralController/referralController.dart';
import 'package:athah_growth/features/core/model/profileResponse/profileResponse.dart';
import 'package:athah_growth/utils/route_name.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:share_plus/share_plus.dart';

class SalesManagerDashboardScreen extends StatefulWidget {
  const SalesManagerDashboardScreen({super.key});

  @override
  State<SalesManagerDashboardScreen> createState() =>
      _SalesManagerDashboardScreenState();
}

class _SalesManagerDashboardScreenState
    extends State<SalesManagerDashboardScreen> {
  ProfileController profileController=Get.put(ProfileController());
  ReferralController controller=Get.put(ReferralController());

  /// Dummy Data (Replace with API)

  String profileImage =
      "https://i.pravatar.cc/300?img=12";

  String userName = "Rahul Sharma";

  String email = "rahul@gmail.com";

  String mobile = "+91 9876543210";

  String referralCode = "ATHAH-SM-4589";

  int totalReferrals = 126;

  double walletBalance = 24580;

  final TextEditingController amountController = TextEditingController();
  final TextEditingController accountHolderController = TextEditingController();
  final TextEditingController accountNumberController = TextEditingController();
  final TextEditingController ifscController = TextEditingController();
  final TextEditingController bankNameController = TextEditingController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    profileController.userProfileApi();
    controller.ReferralApi();

  }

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
                label: "withdrawal_amount".tr,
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

      body: SafeArea(
        child: RefreshIndicator(
          color: const Color(0xffD4AF37),

          onRefresh: () async {

            /// API
            await Future.delayed(
              const Duration(seconds: 1),
            );
          },

          child: ListView(
            padding: const EdgeInsets.all(20),

            children: [

              /// Header

               Row(
                 children: [
                   Text(
                    "sales_manager".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                                 ),
                   Spacer(),
                   GestureDetector(
                     onTap: (){
                       Get.toNamed(RouteName.languageSelectionScreen);
                     },
                       child: Icon(Icons.language,size: 30,color: Colors.white,))
                 ],
               ),

              const SizedBox(height: 6),

              Text(
                "manage_your_referral_earning".tr,
                style: TextStyle(
                  color: Colors.grey.shade400,
                  fontSize: 15,
                ),
              ),

              const SizedBox(height: 25),

              /// Profile Card

              Container(
                padding: const EdgeInsets.all(20),

                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),

                  borderRadius:
                  BorderRadius.circular(24),

                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(.25),
                      blurRadius: 18,
                    )
                  ],
                ),

                child: Obx((){
                  return  Row(
                    children: [

                      Hero(
                        tag: "profile".tr,

                        child: CircleAvatar(
                          radius: 38,
                          backgroundColor:
                          const Color(0xffD4AF37),

                          child: CircleAvatar(
                            radius: 35,
                            backgroundImage:
                            NetworkImage(
                             "https://images.unsplash.com/photo-1506794778202-cad84cf45f1d"
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(width: 18),

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment.start,

                          children: [

                            Text(
                              profileController.fullName.toString(),

                              style: const TextStyle(
                                color: Colors.white,
                                fontWeight:
                                FontWeight.bold,
                                fontSize: 19,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              profileController.emailId.toString(),

                              style: TextStyle(
                                color: Colors.grey.shade400,
                              ),
                            ),

                            const SizedBox(height: 3),

                            Text(
                              profileController.mobileNo.toString(),

                              style: TextStyle(
                                color: Colors.grey.shade400,
                              ),
                            ),
                          ],
                        ),
                      ),

                      Container(
                        padding: const EdgeInsets.all(10),

                        decoration: BoxDecoration(
                          color: const Color(
                            0xffD4AF37,
                          ).withOpacity(.15),

                          borderRadius:
                          BorderRadius.circular(14),
                        ),

                        child: const Icon(
                          Icons.verified_user,
                          color: Color(0xffD4AF37),
                        ),
                      )
                    ],
                  );
                }),
              ),

              const SizedBox(height: 25),

              /// Referral Card

              Container(
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(

                  gradient: const LinearGradient(
                    colors: [
                      Color(0xffD4AF37),
                      Color(0xffF2D57E),
                    ],
                  ),

                  borderRadius:
                  BorderRadius.circular(24),
                ),

                child: Obx((){
                  return Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                       Text(
                        "referral_code".tr,

                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(height: 10),

                      Text(
                        controller.referralCode.toString(),

                        style: const TextStyle(
                          color: Colors.black,
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 28,
                          letterSpacing: 2,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Row(
                        children: [

                          Expanded(
                            child: ElevatedButton.icon(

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
                                    14,
                                  ),
                                ),
                              ),

                              onPressed: () {

                                Clipboard.setData(
                                  ClipboardData(
                                    text: referralCode,
                                  ),
                                );

                                ScaffoldMessenger.of(context)
                                    .showSnackBar(
                                   SnackBar(
                                    content: Text(
                                      "referral_code_copied".tr,
                                    ),
                                  ),
                                );
                              },

                              icon: const Icon(
                                Icons.copy,
                              ),

                              label:  Text(
                                "copy".tr,
                              ),
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: ElevatedButton.icon(

                              style:
                              ElevatedButton.styleFrom(
                                backgroundColor:
                                Colors.white,

                                foregroundColor:
                                Colors.black,

                                shape:
                                RoundedRectangleBorder(
                                  borderRadius:
                                  BorderRadius.circular(
                                    14,
                                  ),
                                ),
                              ),

                              onPressed: () {

                                Share.share(
                                  "Join Athah Growth using my referral code:\n\n$referralCode",
                                );
                              },

                              icon: const Icon(
                                Icons.share,
                              ),

                              label:  Text(
                                "share".tr,
                              ),
                            ),
                          )
                        ],
                      )
                    ],
                  );
                })
              ),

              const SizedBox(height: 25),

              /// Statistics

              Obx((){
                return Row(
                  children: [

                    Expanded(
                      child: _statsCard(
                        title: "total_referral".tr,
                        value: controller.referralSize.toString(),
                        icon: Icons.groups_rounded,
                        color: Colors.blue,
                      ),
                    ),

                    const SizedBox(width: 15),

                    Expanded(
                      child: _statsCard(
                        title: "wallet_balance".tr,
                        value: "₹${controller.walletAmount.toString()}",
                        icon: Icons.account_balance_wallet,
                        color: const Color(0xffD4AF37),
                      ),
                    ),
                  ],
                );
              }),
              SizedBox(height: 10,),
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

              const SizedBox(height: 30),

              /// Withdrawal History

            if(controller.withdrawalList.length>0)
              Row(
                children: [

                   Text(
                    "wihrawal_history".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const Spacer(),

                  TextButton(
                    onPressed: () {
                      Get.toNamed(RouteName.withdrawalHistoryScreen);
                    },
                    child:  Text(
                      "view_all".tr,
                      style: TextStyle(
                        color: Color(0xffD4AF37),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 18),

              Expanded(
                child: Obx((){
                  if(controller.withdrawalList.isEmpty){
                    return  Center(
                      child: Text(
                        "no_withdrawal_found".tr,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    );
                  }

                  return Expanded(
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
                  );
                }),
              ),


              const SizedBox(height: 35),

              /// Logout Button

              SizedBox(
                height: 55,
                width: double.infinity,

                child: ElevatedButton.icon(

                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red.shade600,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(18),
                    ),
                  ),

                  onPressed: () {
                    Utils.showLogoutPopup();
                  //  _showLogoutDialog();
                  },

                  icon: const Icon(
                    Icons.logout,
                    color: Colors.white,
                  ),

                  label:  Text(
                    "logout".tr,
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 30),

              /// Part 2 starts here...
            ],
          ),
        ),
      ),
    );
  }

  Widget _statsCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {

    return GestureDetector(
        onTap: (){
          if(title=="Total Referrals"){
            Get.toNamed(RouteName.myReferralScreen);
          }
        },
      child: Container(
        padding: const EdgeInsets.all(18),

        decoration: BoxDecoration(
          color: const Color(0xff1E1F25),

          borderRadius:
          BorderRadius.circular(22),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.25),
              blurRadius: 14,
            )
          ],
        ),

        child: Column(
          crossAxisAlignment:
          CrossAxisAlignment.start,

          children: [

            CircleAvatar(
              radius: 22,

              backgroundColor:
              color.withOpacity(.15),

              child: Icon(
                icon,
                color: color,
              ),
            ),

            const SizedBox(height: 18),

            Text(
              value,

              style: const TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 22,
              ),
            ),

            const SizedBox(height: 6),

            Text(
              title,

              style: TextStyle(
                color: Colors.grey.shade400,
              ),
            ),
          ],
        ),
      ),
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

  void _showLogoutDialog() {

    showDialog(
      context: context,

      builder: (_) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title:  Text(
            "logout".tr,
            style: TextStyle(
              color: Colors.white,
            ),
          ),

          content:  Text(
            "are_you_sure".tr,
            style: TextStyle(
              color: Colors.white70,
            ),
          ),

          actions: [

            TextButton(
              onPressed: () {
                Utils.showLogoutPopup();
              },

              child:  Text(
                "no".tr,
              ),
            ),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),

              onPressed: () {

                Navigator.pop(context);

                /// Logout API

              },

              child:  Text(
                "logout".tr,
              ),
            ),
          ],
        );
      },
    );
  }
}