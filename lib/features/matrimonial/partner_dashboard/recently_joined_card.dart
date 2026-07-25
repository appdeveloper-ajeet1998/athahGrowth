
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RecentlyJoinedCard
    extends StatelessWidget {
  final String name;
  final String image;
  final String location;
  final String age;
  final VoidCallback onViewProfile;


  const RecentlyJoinedCard({
    super.key,
    required this.name,
    required this.image,
    required this.location,
    required this.age,
    required this.onViewProfile,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      width: 170,
      margin: const EdgeInsets.only(
        left: 20,
        bottom: 10,
      ),

      decoration: BoxDecoration(
        color: const Color(0xff1E1F25),
        borderRadius:
        BorderRadius.circular(20),
      ),

      child: Column(
        children: [

          Expanded(
            child: Stack(
              children: [

                ClipRRect(
                  borderRadius:
                  const BorderRadius.only(
                    topLeft:
                    Radius.circular(20),
                    topRight:
                    Radius.circular(20),
                  ),
                  child:
                  Image.network(
                    image,
                    fit: BoxFit.fitWidth,
                    width: double.infinity,
                  )
                ),

                Positioned(
                  top: 10,
                  left: 10,
                  child: Container(
                    padding:
                    const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.green,
                      borderRadius:
                      BorderRadius.circular(
                          20),
                    ),
                    child: const Text(
                      "NEW",
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight:
                        FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          Padding(
            padding:
            const EdgeInsets.all(12),
            child: Column(
              children: [

                 Text(
                  name !=null
                   ? name
                   : "New User",
                  maxLines: 1,
                  overflow:
                  TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.bold,
                    fontSize: 15,
                  ),
                ),

                const SizedBox(height: 4),

                 Text(
                    age !=null ? Utils.calculateAge(age)+" yrs"+ " • " +location
                   : "25 yrs • Mumbai",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 13
                  ),
                ),

                const SizedBox(height: 10),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed:  onViewProfile,
                    style:
                    ElevatedButton.styleFrom(
                      backgroundColor:
                      const Color(
                          0xffD4AF37),
                      foregroundColor:
                      Colors.black,
                    ),

                    child:  Text(
                      "view_profile".tr,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}