import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PartnerCard extends StatelessWidget {
  final String image;
  final String name;
  final int age;
  final String city;
  final String profession;
  final String education;
  final String religion;
  final String company;
  final String income;
  final int matchPercentage;
  final bool verified;

  final VoidCallback onInterest;
  final VoidCallback onChat;
  final VoidCallback onCall;
  final VoidCallback onViewProfile;

  const PartnerCard({
    super.key,
    required this.image,
    required this.name,
    required this.age,
    required this.city,
    required this.profession,
    required this.education,
    required this.religion,
    required this.company,
    required this.income,
    required this.matchPercentage,
    required this.verified,
    required this.onInterest,
    required this.onChat,
    required this.onCall,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,
        children: [

          /// IMAGE
          Stack(
            children: [

              ClipRRect(
                borderRadius:
                const BorderRadius.vertical(
                  top: Radius.circular(28),
                ),
                child: Image.network(
                  image,
                  height: 200,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),

              // Positioned(
              //   top: 16,
              //   right: 16,
              //   child: Container(
              //     padding:
              //     const EdgeInsets.symmetric(
              //       horizontal: 12,
              //       vertical: 8,
              //     ),
              //     decoration: BoxDecoration(
              //       gradient:
              //       const LinearGradient(
              //         colors: [
              //           Color(0xffD4AF37),
              //           Color(0xffF7D774),
              //         ],
              //       ),
              //       borderRadius:
              //       BorderRadius.circular(30),
              //     ),
              //     child: Row(
              //       children: [
              //
              //         const Icon(
              //           Icons.favorite,
              //           color: Colors.red,
              //           size: 18,
              //         ),
              //
              //         const SizedBox(width: 6),
              //
              //         Text(
              //           "$matchPercentage% Match",
              //           style:
              //           const TextStyle(
              //             color: Colors.black,
              //             fontWeight:
              //             FontWeight.bold,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),
            ],
          ),

          Padding(
            padding:
            const EdgeInsets.all(18),
            child: Column(
              crossAxisAlignment:
              CrossAxisAlignment.start,
              children: [

                /// NAME
                Row(
                  children: [

                    Expanded(
                      child: Text(
                        name,
                        style:
                        const TextStyle(
                          color:
                          Colors.white,
                          fontSize: 18,
                          fontWeight:
                          FontWeight.bold,
                        ),
                      ),
                    ),

                    if (verified)
                      Container(
                        padding:
                        const EdgeInsets
                            .symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration:
                        BoxDecoration(
                          color: Colors.green
                              .withOpacity(
                              .15),
                          borderRadius:
                          BorderRadius
                              .circular(
                              20),
                        ),
                        child: const Row(
                          mainAxisSize:
                          MainAxisSize.min,
                          children: [

                            Icon(
                              Icons.verified,
                              size: 16,
                              color:
                              Colors.green,
                            ),

                            SizedBox(
                                width: 4),

                            Text(
                              "Verified",
                              style:
                              TextStyle(
                                color:
                                Colors.green,
                              ),
                            ),
                          ],
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                Text(
                  "$age Years • $city",
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 14,
                  ),
                ),

                const SizedBox(height: 4),

                Text(
                  profession,
                  style: const TextStyle(
                    color: Colors.white70,
                  ),
                ),

                const SizedBox(height: 18),



                /// BUTTONS
                Row(
                  children: [

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                        onInterest,
                        icon: const Icon(
                          Icons.favorite,
                          size: 18,
                        ),
                        label:
                         Text(
                          "interest".tr,
                        ),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          const Color(
                              0xffD4AF37),
                          foregroundColor:
                          Colors.black,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                14),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                        onChat,
                        icon: const Icon(
                          Icons.chat,
                          size: 18,
                        ),
                        label:
                         Text(
                          "chat".tr,
                        ),
                        style:
                        ElevatedButton
                            .styleFrom(
                          backgroundColor:
                          Colors.white10,
                          foregroundColor:
                          Colors.white,
                          shape:
                          RoundedRectangleBorder(
                            borderRadius:
                            BorderRadius
                                .circular(
                                14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 10),

                Row(
                  children: [

                    Expanded(
                      child:
                      OutlinedButton.icon(
                        onPressed:
                        onCall,
                        icon: const Icon(
                          Icons.call,
                          size: 18,
                        ),
                        label:
                         Text(
                          "call".tr,
                        ),
                      ),
                    ),

                    const SizedBox(width: 10),

                    Expanded(
                      child:
                      OutlinedButton.icon(
                        onPressed:
                        onViewProfile,
                        icon: const Icon(
                          Icons.person,
                          size: 18,
                        ),
                        label:
                         Text(
                          "profile".tr,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  static Widget _chip(
      IconData icon,
      String text) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff2A2B33),
        borderRadius:
        BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize:
        MainAxisSize.min,
        children: [

          Icon(
            icon,
            color:
            const Color(0xffD4AF37),
            size: 16,
          ),

          const SizedBox(width: 5),

          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _statTile(
      String title,
      String value,
      ) {
    return Container(
      padding:
      const EdgeInsets.symmetric(
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: const Color(0xff2A2B33),
        borderRadius:
        BorderRadius.circular(14),
      ),
      child: Column(
        children: [

          Text(
            value,
            style: const TextStyle(
              color: Colors.white,
              fontWeight:
              FontWeight.bold,
            ),
          ),

          const SizedBox(height: 4),

          Text(
            title,
            style: const TextStyle(
              color: Colors.white54,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}