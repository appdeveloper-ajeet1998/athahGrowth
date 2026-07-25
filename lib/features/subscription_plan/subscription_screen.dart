import 'package:athah_growth/features/core/controller/subscriptionController/SubscriptionController.dart';
import 'package:athah_growth/features/core/model/subscriptionResponse/subscription_response.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() =>
      _SubscriptionScreenState();
}

class _SubscriptionScreenState
    extends State<SubscriptionScreen> {

  SubscriptionController controller=Get.put(SubscriptionController());

  int? selectedPlan; // Monthly Default
  String? selectedPlanId; // Monthly Default

  @override
  void initState() {
    // TODO: implement initState
    super.initState();

  }


  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor:
      const Color(0xff121212),

      appBar: AppBar(
        backgroundColor:
        const Color(0xff121212),
        elevation: 0,
        title:  Text(
          "premium_plans".tr,
        ),
      ),

      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(20),
        color: const Color(0xff121212),
        child: SafeArea(
          child: SizedBox(
            height: 55,
            child: Obx((){
              return ElevatedButton(
                style:
                ElevatedButton.styleFrom(
                  backgroundColor:
                  const Color(
                    0xffD4AF37,
                  ),
                  foregroundColor:
                  Colors.black,
                  shape:
                  RoundedRectangleBorder(
                    borderRadius:
                    BorderRadius.circular(
                        16),
                  ),
                ),
                onPressed: () {

                  if(selectedPlanId == null){
                    Utils.showError("Please select plan");
                    return;

                  }

                  controller.CreteOrderApi(selectedPlanId.toString());
                  /// Payment Screen
                },
                // ${controller.planList[selectedPlan].name}
                child: Text(
                  controller.hasSubscription.value
                      ? "upgrade_plan".tr
                      : "continue".tr,
                  style: const TextStyle(
                    fontWeight:
                    FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              );
            })
          ),
        ),
      ),

      body: SingleChildScrollView(
        padding:
        const EdgeInsets.all(20),

        child: Column(
          children: [

            /// HEADER
            Container(
              width: double.infinity,
              padding:
              const EdgeInsets.all(24),
              decoration:
              BoxDecoration(
                gradient:
                const LinearGradient(
                  colors: [
                    Color(0xffD4AF37),
                    Color(0xffB8860B),
                  ],
                ),
                borderRadius:
                BorderRadius.circular(
                    30),
              ),
              child:  Column(
                children: [

                  Icon(
                    Icons.workspace_premium,
                    size: 60,
                    color: Colors.black,
                  ),

                  SizedBox(height: 15),

                  Text(
                    "ATHAH GOLD",
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 8),

                  Text(
                    "unlock_your_full_potential".tr,
                    textAlign:
                    TextAlign.center,
                    style: TextStyle(
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 25),

            Obx(() {

              if (!controller.hasSubscription.value ||
                  controller.currentSubscription == null) {
                return const SizedBox();
              }

              final subscription = controller.currentSubscription!;
              final plan = subscription.plan!;

              return Container(
                margin: const EdgeInsets.only(bottom: 25),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: const Color(0xff1E1F25),
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(
                    color: const Color(0xffD4AF37),
                  ),
                ),
                child: Column(
                  crossAxisAlignment:
                  CrossAxisAlignment.start,
                  children: [

                     Row(
                      children: [

                        Icon(
                          Icons.workspace_premium,
                          color: Color(0xffD4AF37),
                        ),

                        SizedBox(width: 8),

                        Text(
                          "current_subscription".tr,
                          style: TextStyle(
                            color: Color(0xffD4AF37),
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        )
                      ],
                    ),

                    const SizedBox(height: 18),

                    Text(
                      plan.name ?? "",
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 8),

                    Text(
                      "₹ ${plan.price}",
                      style: const TextStyle(
                        color: Color(0xffD4AF37),
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    const SizedBox(height: 20),

                    Row(
                      children: [

                        const Icon(
                          Icons.calendar_today,
                          color: Colors.white70,
                          size: 18,
                        ),

                        const SizedBox(width: 8),

                        Expanded(
                          child: Text(
                            "Valid till : ${Utils.formatDate(subscription.endDate)}",
                            style: const TextStyle(
                              color: Colors.white70,
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 10),

                    Row(
                      children: [

                        const Icon(
                          Icons.check_circle,
                          color: Colors.green,
                        ),

                        const SizedBox(width: 8),

                        Text(
                          subscription.status!.toUpperCase(),
                          style: const TextStyle(
                            color: Colors.green,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              );
            }),

            /// BENEFITS
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children:  [

                _BenefitChip(
                  title:
                  "unlimited_interest".tr,
                ),

                _BenefitChip(
                  title:
                  "premium_job".tr,
                ),

                _BenefitChip(
                  title:
                  "marketplace_boost".tr,
                ),

                _BenefitChip(
                  title:
                  "verified_badge".tr,
                ),

                _BenefitChip(
                  title:
                  "expert_discount".tr,
                ),

                _BenefitChip(
                  title:
                  "priority_support".tr,
                ),
              ],
            ),

            const SizedBox(height: 25),

            Obx((){

              if (controller.isLoading.value) {
                return const Center(
                  child: CircularProgressIndicator(),
                );
              }

              return   ListView.builder(
                shrinkWrap: true,
                physics:
                const NeverScrollableScrollPhysics(),
                itemCount: controller.planList.length,
                itemBuilder:
                    (context_, index) {

                  final plan =
                  controller.planList[index];
                 // selectedPlanId=controller.planList[0].id.toString();

                  final bool isCurrentPlan =
                      controller.currentSubscription?.planId == plan.id;
                  return _PlanCard(
                    plan: plan,
                    isSelected: selectedPlanId == plan.id,
                    isCurrentPlan: isCurrentPlan,
                    onTap: () {
                      if (isCurrentPlan) {
                        Get.snackbar(
                          "Already Active",
                          "You are already subscribed to this plan.",
                          snackPosition: SnackPosition.TOP
                        );

                        return;
                      }

                      setState(() {
                        //selectedPlan = index;
                        selectedPlanId=plan.id.toString();
                      });
                      print("Plan Id: "+selectedPlanId.toString());
                    },
                  );
                },
              );
            }),
            /// PLANS


            const SizedBox(height: 25),

            /// COMPARISON TABLE
          /*  Container(
              padding:
              const EdgeInsets.all(20),
              decoration:
              BoxDecoration(
                color:
                const Color(
                    0xff1E1F25),
                borderRadius:
                BorderRadius.circular(
                    24),
              ),
              child: Column(
                children:  [

                  Text(
                    "premium_benefits".tr,
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontSize: 18,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 20),

                  _ComparisonRow(
                    feature:
                    "Matrimony Interests",
                    free: "5",
                    premium: "∞",
                  ),

                  _ComparisonRow(
                    feature:
                    "Job Applications",
                    free: "3",
                    premium: "∞",
                  ),

                  _ComparisonRow(
                    feature:
                    "Marketplace Posts",
                    free: "2",
                    premium: "∞",
                  ),

                  _ComparisonRow(
                    feature:
                    "Expert Sessions",
                    free: "✗",
                    premium: "✓",
                  ),

                  _ComparisonRow(
                    feature:
                    "Verified Badge",
                    free: "✗",
                    premium: "✓",
                  ),
                ],
              ),
            ),*/

            const SizedBox(height: 25),

            /// TRUST SECTION
            Container(
              padding:
              const EdgeInsets.all(20),
              decoration:
              BoxDecoration(
                color:
                const Color(
                    0xff1E1F25),
                borderRadius:
                BorderRadius.circular(
                    24),
              ),
              child: const Column(
                children: [

                  Icon(
                    Icons.security,
                    color:
                    Color(
                        0xffD4AF37),
                    size: 40,
                  ),

                  SizedBox(height: 10),

                  Text(
                    "100% Secure Payments",
                    style: TextStyle(
                      color:
                      Colors.white,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 5),

                  Text(
                    "Powered by Razorpay",
                    style: TextStyle(
                      color:
                      Colors.white60,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }
}

class _BenefitChip extends StatelessWidget {
  final String title;

  const _BenefitChip({
    required this.title,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 14,
        vertical: 10,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xffD4AF37)
              .withOpacity(.20),
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [

          const Icon(
            Icons.check_circle,
            color: Color(0xffD4AF37),
            size: 16,
          ),

          const SizedBox(width: 8),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
class _PlanCard extends StatelessWidget {
  final Data plan;
  final bool isSelected;
  final bool isCurrentPlan;
  final VoidCallback onTap;

  const _PlanCard({
    required this.plan,
    required this.isSelected,
    required this.isCurrentPlan,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {

    return GestureDetector(
      onTap: isCurrentPlan ? null : onTap,
      child: Container(
        margin:
        const EdgeInsets.only(bottom: 16),

        decoration: BoxDecoration(
          color: isCurrentPlan
              ? Colors.green.withOpacity(0.08)
              : const Color(0xff1E1F25),
          borderRadius: BorderRadius.circular(24),
          border: Border.all(
            color: isCurrentPlan
                ? Colors.green
                : isSelected
                ? const Color(0xffD4AF37)
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          children: [

            Padding(
              padding:
              const EdgeInsets.all(20),
              child: Column(
                children: [

                  Row(
                    children: [

                      Expanded(
                        child: Column(
                          crossAxisAlignment:
                          CrossAxisAlignment
                              .start,
                          children: [

                            Row(
                              children: [
                                Text(
                                  plan.name.toString(),
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize: 22,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),
                                SizedBox(width: 20,),
                                Text(
                                  "("+plan.durationDays.toString()+" days)",
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white,
                                    fontSize: 15,
                                    fontWeight:
                                    FontWeight
                                        .bold,
                                  ),
                                ),
                              ],
                            ),

                            const SizedBox(
                                height: 8),

                            Text(
                              plan.price.toString(),
                              style:
                              const TextStyle(
                                color: Color(
                                    0xffD4AF37),
                                fontSize: 30,
                                fontWeight:
                                FontWeight
                                    .bold,
                              ),
                            ),
                          ],
                        ),
                      ),

                      isCurrentPlan
                          ? Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          "CURRENT",
                          style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 11,
                          ),
                        ),
                      )
                          : AnimatedContainer(
                        duration: const Duration(milliseconds: 250),
                        height: 28,
                        width: 28,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? const Color(0xffD4AF37)
                                : Colors.grey,
                            width: 2,
                          ),
                          color: isSelected
                              ? const Color(0xffD4AF37)
                              : Colors.transparent,
                        ),
                        child: isSelected
                            ? const Icon(
                          Icons.check,
                          color: Colors.black,
                          size: 18,
                        )
                            : null,
                      ),
                    ],
                  ),

                  const SizedBox(height: 16),

                  ...(plan.features
                  as List<String>)
                      .map(
                        (feature) =>
                        Padding(
                          padding:
                          const EdgeInsets.only(
                            bottom: 10,
                          ),
                          child: Row(
                            children: [

                              const Icon(
                                Icons.check_circle,
                                color: Color(
                                    0xffD4AF37),
                                size: 18,
                              ),

                              const SizedBox(
                                  width: 10),

                              Expanded(
                                child: Text(
                                  feature,
                                  style:
                                  const TextStyle(
                                    color:
                                    Colors.white70,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
class _ComparisonRow extends StatelessWidget {
  final String feature;
  final String free;
  final String premium;

  const _ComparisonRow({
    required this.feature,
    required this.free,
    required this.premium,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.symmetric(
        vertical: 10,
      ),
      child: Row(
        children: [

          Expanded(
            flex: 3,
            child: Text(
              feature,
              style: const TextStyle(
                color: Colors.white,
              ),
            ),
          ),

          Expanded(
            child: Center(
              child: Text(
                free,
                style: const TextStyle(
                  color: Colors.white60,
                ),
              ),
            ),
          ),

          Expanded(
            child: Center(
              child: Text(
                premium,
                style: const TextStyle(
                  color: Color(0xffD4AF37),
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
}