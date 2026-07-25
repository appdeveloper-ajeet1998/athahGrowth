import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

import 'expert_details_screen.dart';


class ExpertsListScreen extends StatefulWidget {
  final String categoryName;
  final String categoryId;

  const ExpertsListScreen({
    super.key,
    required this.categoryName,
    required this.categoryId,
  });

  @override
  State<ExpertsListScreen> createState() => _ExpertsListScreenState();
}

class _ExpertsListScreenState extends State<ExpertsListScreen> {
  AdviceController controller=Get.put(AdviceController());

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
   // title = Get.arguments["name"].toString();

    //controller.adviceExpert("");



  }

  @override
  Widget build(BuildContext context) {



    return Scaffold(
      backgroundColor: const Color(0xff121212),

      appBar: AppBar(
        backgroundColor: const Color(0xff121212),
        title: Text(widget.categoryName),
      ),

      body:
          Obx((){
            return ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: controller.expertData.length,
              itemBuilder: (context, index) {
                var expert = controller.expertData[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 18),
                  decoration: BoxDecoration(
                    color: const Color(0xff1E1F25),
                    borderRadius: BorderRadius.circular(24),
                  ),
                  child: Column(
                    children: [

                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Row(
                          children: [

                            CircleAvatar(
                              radius: 36,
                              backgroundImage:
                              NetworkImage(
                                expert.image != null ? expert.image.toString()
                                    :
                                    "https://images.unsplash.com/photo-1511707171634-5f897ff02aa9"
                              )
                            ),

                            const SizedBox(width: 15),

                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                CrossAxisAlignment.start,
                                children: [

                                  Text(
                                    expert!.user!.fullName.toString(),
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontWeight:
                                      FontWeight.bold,
                                      fontSize: 18,
                                    ),
                                  ),

                                  const SizedBox(height: 5),

                                  Text(
                                    expert.expertise.toString(),
                                    style: const TextStyle(
                                      color: Colors.white70,
                                    ),
                                  ),

                                  const SizedBox(height: 10),

                                  Row(
                                    children: [

                                      const Icon(
                                        Icons.work_outline,
                                        color: Colors.grey,
                                        size: 16,
                                      ),

                                      const SizedBox(width: 4),

                                      Text(
                                        expert.experienceYears.toString()+" Years",
                                        style:
                                        const TextStyle(
                                          color:
                                          Colors.white60,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 6),

                                  Row(
                                    children: [

                                      const Icon(
                                        Icons.star,
                                        color: Colors.amber,
                                        size: 16,
                                      ),

                                      const SizedBox(width: 4),

                                      Text(
                                        "${expert.rating} (${expert.ratingCount})",
                                        style:
                                        const TextStyle(
                                          color:
                                          Colors.white60,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Column(
                              children: [

                                Text(
                                  "₹"+expert.consultationFee!,
                                  style: const TextStyle(
                                    color: Color(0xffD4AF37),
                                    fontWeight:
                                    FontWeight.bold,
                                    fontSize: 18,
                                  ),
                                ),

                                const Text(
                                  "/session",
                                  style: TextStyle(
                                    color: Colors.white54,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),

                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(14),
                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                            const Color(0xffD4AF37),
                            foregroundColor:
                            Colors.black,
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ExpertDetailsScreen(
                                      expert: expert,
                                    ),
                              ),
                            );
                          },
                          child: const Text(
                            "View Details",
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          })

    );
  }
}