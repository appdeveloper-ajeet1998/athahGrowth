import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:athah_growth/features/core/model/sessionbookingResponse/sessionBookingResponse.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class AdviceSessionBookingScreen extends StatefulWidget {
  const AdviceSessionBookingScreen({super.key});

  @override
  State<AdviceSessionBookingScreen> createState() =>
      _AdviceSessionBookingScreenState();
}

class _AdviceSessionBookingScreenState
    extends State<AdviceSessionBookingScreen>
    with SingleTickerProviderStateMixin {

  AdviceController controller=Get.put(AdviceController());

  late TabController _tabController;

  final List<AdviceBookingModel> upcomingBookings = [

    AdviceBookingModel(
      image:
      "https://i.pravatar.cc/300?img=12",
      expertName: "Dr. Rahul Sharma",
      expertise: "Marriage Counselor",
      rating: 4.8,
      fee: "₹499",
      date: "25 Jun 2026",
      time: "11:00 AM",
      duration: "30 Minutes",
      status: "Upcoming",
    ),

    AdviceBookingModel(
      image:
      "https://i.pravatar.cc/300?img=15",
      expertName: "Dr. Amit Verma",
      expertise: "Relationship Expert",
      rating: 4.9,
      fee: "₹699",
      date: "28 Jun 2026",
      time: "04:30 PM",
      duration: "45 Minutes",
      status: "Upcoming",
    ),

  ];

  final List<AdviceBookingModel> completedBookings = [

    AdviceBookingModel(
      image:
      "https://i.pravatar.cc/300?img=24",
      expertName: "Dr. Priya Singh",
      expertise: "Family Counselor",
      rating: 4.9,
      fee: "₹399",
      date: "18 Jun 2026",
      time: "02:00 PM",
      duration: "30 Minutes",
      status: "Completed",
    ),

    AdviceBookingModel(
      image:
      "https://i.pravatar.cc/300?img=35",
      expertName: "Dr. Neha Gupta",
      expertise: "Psychologist",
      rating: 4.7,
      fee: "₹599",
      date: "12 Jun 2026",
      time: "12:00 PM",
      duration: "60 Minutes",
      status: "Completed",
    ),

  ];

  void cancelBookingDialog(AdviceBookingModel booking) {

    showDialog(

      context: context,

      builder: (context) {

        return AlertDialog(

          backgroundColor: const Color(0xff1E1F25),

          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),

          title: const Text(
            "Cancel Session",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
            ),
          ),

          content: Text(
            "Are you sure you want to cancel your session with\n\n${booking.expertName}?",
            style: const TextStyle(
              color: Colors.white70,
            ),
          ),

          actions: [

            TextButton(

              onPressed: () {
                Navigator.pop(context);
              },

              child: const Text(
                "No",
                style: TextStyle(color: Colors.white70),
              ),
            ),

            ElevatedButton(

              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
              ),

              onPressed: () {

                Navigator.pop(context);

                setState(() {
                  upcomingBookings.remove(booking);
                });

                ScaffoldMessenger.of(context).showSnackBar(

                  const SnackBar(
                    backgroundColor: Colors.green,
                    content: Text("Session cancelled successfully."),
                  ),
                );

                /// Later
                /// controller.cancelBooking(booking.id);

              },

              child: const Text(
                "Yes",
                style: TextStyle(color: Colors.white),
              ),
            ),

          ],
        );
      },
    );
  }
  void showReviewBottomSheet(BookingData booking) {

    final TextEditingController reviewController =
    TextEditingController();

    double rating = 5;

    showModalBottomSheet(

      context: context,

      isScrollControlled: true,

      backgroundColor: const Color(0xff1E1F25),

      shape: const RoundedRectangleBorder(

        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),

      ),

      builder: (_) {

        return StatefulBuilder(

          builder: (context, setModalState) {

            return Padding(

              padding: EdgeInsets.only(

                left: 20,
                right: 20,
                top: 20,

                bottom:
                MediaQuery.of(context).viewInsets.bottom + 20,

              ),

              child: Column(

                mainAxisSize: MainAxisSize.min,

                children: [

                  const Text(

                    "Leave Review",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 20,

                      fontWeight: FontWeight.bold,

                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(

                    mainAxisAlignment:
                    MainAxisAlignment.center,

                    children: List.generate(5, (index) {

                      return IconButton(

                        onPressed: () {

                          setModalState(() {

                            rating = index + 1.0;

                          });

                        },

                        icon: Icon(

                          index < rating

                              ? Icons.star

                              : Icons.star_border,

                          color: Colors.amber,

                          size: 34,

                        ),
                      );
                    }),
                  ),

                  TextField(

                    controller: reviewController,

                    maxLines: 4,

                    style: const TextStyle(color: Colors.white),

                    decoration: InputDecoration(

                      hintText: "Write your review...",

                      hintStyle: const TextStyle(
                        color: Colors.white38,
                      ),

                      filled: true,

                      fillColor: Colors.black26,

                      border: OutlineInputBorder(

                        borderRadius:
                        BorderRadius.circular(15),

                        borderSide: BorderSide.none,

                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(

                    width: double.infinity,

                    child: ElevatedButton(

                      onPressed: () {

                        Navigator.pop(context);

                        ScaffoldMessenger.of(context)
                            .showSnackBar(

                          const SnackBar(

                            content: Text(
                              "Review submitted successfully.",
                            ),

                          ),
                        );

                        controller.giveExpertReviewApi(rating.toString(),reviewController.text,booking.id.toString());

                        /// Later
                        /// controller.submitReview();

                      },

                      style: ElevatedButton.styleFrom(

                        backgroundColor:
                        const Color(0xffD4AF37),

                        foregroundColor: Colors.black,

                      ),

                      child: const Text("Submit"),

                    ),
                  ),

                ],
              ),
            );
          },
        );
      },
    );
  }

  @override
  void initState() {
    super.initState();

    _tabController = TabController(
      length: 2,
      vsync: this,
    );

    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.SessionBookingApi();
    });


  }

  @override
  void dispose() {

    _tabController.dispose();

    super.dispose();

  }

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xff121212),

      appBar: AppBar(

        backgroundColor: const Color(0xff121212),

        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),

        centerTitle: true,

        title: const Text(

          "Advice Sessions",

          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),

        bottom: TabBar(

          controller: _tabController,

          indicatorColor: const Color(0xffD4AF37),

          labelColor: const Color(0xffD4AF37),

          unselectedLabelColor: Colors.white60,

          tabs: const [

            Tab(
              text: "Upcoming",
            ),

            Tab(
              text: "Completed",
            ),

          ],
        ),
      ),

      body: TabBarView(

        controller: _tabController,

        children: [

         Obx((){
           return  controller.pendingBookings.isEmpty

               ? emptyWidget()

               : RefreshIndicator(
                onRefresh: () async {
               controller.SessionBookingApi();
               await Future.delayed(
                   const Duration(seconds: 1));

             },

                 child: ListView.builder(
                                padding:
                                const EdgeInsets.all(16),
                                itemCount:
                                upcomingBookings.length,

                                itemBuilder: (_, index) {

                 return upcomingCard(
                     controller.pendingBookings[index]);

                                },
                              ),
               );
         }),

        Obx((){
          return   controller.completedBookings.isEmpty

          ? emptyWidget()

              : RefreshIndicator(

            onRefresh: () async {
              controller.SessionBookingApi();
              await Future.delayed(
                  const Duration(seconds: 1));

            },
                child: ListView.builder(

                          padding:
                          const EdgeInsets.all(16),

                          itemCount:
                          controller.completedBookings.length,

                          itemBuilder: (_, index) {

                          return completedCard(
                        controller.completedBookings[index]);

                          },
                          ),
              );
        })

        ],
      ),
    );
  }

  Widget upcomingCard(BookingData booking) {

    return Container(

      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(

        color: const Color(0xff1E1F25),

        borderRadius: BorderRadius.circular(20),

        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(.25),
            blurRadius: 10,
            offset: const Offset(0,5),
          ),
        ],

      ),

      child: Padding(

        padding: const EdgeInsets.all(18),

        child: Column(

          children: [

            Row(

              children: [

                CircleAvatar(

                  radius: 35,

                  backgroundImage: NetworkImage(
                    booking.expert!.image.toString(),
                  ),

                ),

                const SizedBox(width: 15),

                Expanded(

                  child: Column(

                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      Text(

                        booking.expert!.user!.fullName.toString(),

                        style: const TextStyle(

                          color: Colors.white,

                          fontWeight: FontWeight.bold,

                          fontSize: 18,

                        ),

                      ),

                      const SizedBox(height: 5),

                      Text(

                        booking.expert!.expertise.toString(),

                        style: const TextStyle(

                          color: Colors.white60,

                          fontSize: 14,

                        ),

                      ),

                      const SizedBox(height: 8),

                      Row(

                        children: [

                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          ),

                          const SizedBox(width: 5),

                          Text(

                            booking.expert!.ratingCount.toString(),

                            style: const TextStyle(

                              color: Colors.white,

                            ),

                          ),

                        ],
                      ),

                    ],
                  ),
                ),

                Text(

                  "₹"+booking.expert!.consultationFee.toString(),

                  style: const TextStyle(

                    color: Color(0xffD4AF37),

                    fontWeight: FontWeight.bold,

                    fontSize: 22,

                  ),

                )

              ],
            ),

            const SizedBox(height: 18),

            Divider(color: Colors.grey.shade800),

            const SizedBox(height: 15),

            Row(

              children: [

                Expanded(

                  child: Row(

                    children: [

                      const Icon(
                        Icons.calendar_month,
                        color: Color(0xffD4AF37),
                      ),

                      const SizedBox(width: 8),

                      Text(

                        Utils.formatDate(booking.scheduledAt),
                        style: const TextStyle(
                          color: Colors.white70,
                        ),

                      ),

                    ],
                  ),
                ),

                Expanded(

                  child: Row(

                    children: [

                      const Icon(
                        Icons.access_time,
                        color: Colors.orange,
                      ),

                      const SizedBox(width: 8),

                      Text(

                        booking.time.toString(),

                        style: const TextStyle(
                          color: Colors.white70,
                        ),

                      ),

                    ],
                  ),
                ),

              ],
            ),

            const SizedBox(height: 15),

            Row(

              children: [

                Expanded(

                  child: Row(

                    children: [

                      const Icon(
                        Icons.timer,
                        color: Colors.green,
                      ),

                      const SizedBox(width: 8),

                      Text(

                        "1 Hour",

                        style: const TextStyle(
                          color: Colors.white70,
                        ),

                      ),

                    ],
                  ),
                ),

                Container(

                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 7,
                  ),

                  decoration: BoxDecoration(

                    color: Colors.orange.withOpacity(.15),

                    borderRadius: BorderRadius.circular(30),

                  ),

                  child: const Text(

                    "Upcoming",

                    style: TextStyle(

                      color: Colors.orange,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                )

              ],
            ),

            const SizedBox(height: 22),

          /*  Row(

              children: [
                Expanded(

                  child: ElevatedButton.icon(

                    onPressed: (){

                      /// Reschedule

                    },

                    icon: const Icon(Icons.edit_calendar),

                    label: const Text("Reschedule"),

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.orange,

                      foregroundColor: Colors.white,

                    ),

                  ),

                ),

              ],
            ),*/

            const SizedBox(height: 10),

            SizedBox(
             width: double.infinity,
              child: ElevatedButton.icon(

                onPressed: (){
                  /// Join Session
                },

                icon: const Icon(Icons.video_call),

                label: const Text("Join"),

                style: ElevatedButton.styleFrom(

                  backgroundColor: Colors.green,

                  foregroundColor: Colors.white,

                ),

              ),

            ),
           /* SizedBox(

              width: double.infinity,

              child: OutlinedButton.icon(

                onPressed: (){

                  cancelBookingDialog(booking);

                },

                icon: const Icon(Icons.cancel),

                label: const Text("Cancel Session"),

                style: OutlinedButton.styleFrom(

                  foregroundColor: Colors.red,

                  side: const BorderSide(
                    color: Colors.red,
                  ),

                ),

              ),

            ),*/

          ],
        ),
      ),
    );
  }
  Widget completedCard(BookingData booking) {

    return Container(

      margin: const EdgeInsets.only(bottom: 18),

      decoration: BoxDecoration(

        color: const Color(0xff1E1F25),

        borderRadius: BorderRadius.circular(20),

      ),

      child: Padding(

        padding: const EdgeInsets.all(18),

        child: Column(

          children: [

            Row(

              children: [

                CircleAvatar(

                  radius: 35,

                  backgroundImage: NetworkImage(
                    booking.expert!.image.toString(),
                  ),

                ),

                const SizedBox(width: 15),

                Expanded(

                  child: Column(

                    crossAxisAlignment:
                    CrossAxisAlignment.start,

                    children: [

                      Text(

                        booking.expert!.user!.fullName.toString(),

                        style: const TextStyle(

                          color: Colors.white,

                          fontWeight: FontWeight.bold,

                          fontSize: 18,

                        ),

                      ),

                      const SizedBox(height: 5),

                      Text(

                        booking.expert!.expertise.toString(),

                        style: const TextStyle(

                          color: Colors.white60,

                        ),

                      ),

                      const SizedBox(height: 8),

                      Row(

                        children: [

                          const Icon(
                            Icons.star,
                            color: Colors.amber,
                            size: 18,
                          ),

                          const SizedBox(width: 5),

                          Text(

                            booking.expert!.ratingCount.toString(),

                            style: const TextStyle(
                              color: Colors.white,
                            ),

                          ),

                        ],
                      ),

                    ],
                  ),
                ),

                Container(

                  padding: const EdgeInsets.symmetric(

                    horizontal: 12,

                    vertical: 6,

                  ),

                  decoration: BoxDecoration(

                    color: Colors.green.withOpacity(.15),

                    borderRadius: BorderRadius.circular(25),

                  ),

                  child: const Text(

                    "Completed",

                    style: TextStyle(

                      color: Colors.green,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                )

              ],
            ),

            const SizedBox(height: 18),

            Divider(color: Colors.grey.shade800),

            const SizedBox(height: 15),

            Row(

              children: [

                Expanded(

                  child: Text(

                    Utils.formatDate(booking.scheduledAt),

                    style: const TextStyle(
                      color: Colors.white70,
                    ),

                  ),

                ),

                Expanded(

                  child: Text(

                    booking.time.toString(),

                    style: const TextStyle(
                      color: Colors.white70,
                    ),

                  ),

                ),

              ],
            ),

            const SizedBox(height: 22),

            if(booking.review==null && booking.ratingGiven==null)
            Row(

              children: [

                Expanded(

                  child: ElevatedButton.icon(

                    onPressed: (){

                      showReviewBottomSheet(booking);

                    },

                    icon: const Icon(Icons.star),

                    label: const Text("Leave Review"),

                    style: ElevatedButton.styleFrom(

                      backgroundColor:
                      const Color(0xffD4AF37),

                      foregroundColor: Colors.black,

                    ),

                  ),

                ),

              /*  const SizedBox(width: 10),

                Expanded(

                  child: ElevatedButton.icon(

                    onPressed: (){

                      /// Book Again

                    },

                    icon: const Icon(Icons.refresh),

                    label: const Text("Book Again"),

                    style: ElevatedButton.styleFrom(

                      backgroundColor: Colors.blue,

                      foregroundColor: Colors.white,

                    ),

                  ),

                ),*/

              ],
            ),

          ],
        ),
      ),
    );
  }
  Widget emptyWidget() {

    return Center(

      child: Padding(

        padding: const EdgeInsets.all(25),

        child: Column(

          mainAxisAlignment: MainAxisAlignment.center,

          children: [

            Icon(

              Icons.calendar_month,

              size: 90,

              color: Colors.grey.shade700,

            ),

            const SizedBox(height: 20),

            const Text(

              "No Sessions Found",

              style: TextStyle(

                color: Colors.white,

                fontWeight: FontWeight.bold,

                fontSize: 22,

              ),
            ),

            const SizedBox(height: 10),

            const Text(

              "Book your first advice session with our experts.",

              textAlign: TextAlign.center,

              style: TextStyle(

                color: Colors.white60,

                fontSize: 15,

              ),
            ),

            const SizedBox(height: 25),

            ElevatedButton.icon(

              onPressed: () {

                /// Navigate to Experts Screen

              },

              icon: const Icon(Icons.search),

              label: const Text("Explore Experts"),

              style: ElevatedButton.styleFrom(

                backgroundColor:
                const Color(0xffD4AF37),

                foregroundColor: Colors.black,

                padding: const EdgeInsets.symmetric(

                  horizontal: 30,

                  vertical: 14,

                ),

                shape: RoundedRectangleBorder(

                  borderRadius:
                  BorderRadius.circular(12),

                ),
              ),
            ),

          ],
        ),
      ),
    );
  }

}

class AdviceBookingModel {

  final String image;
  final String expertName;
  final String expertise;
  final double rating;
  final String fee;
  final String date;
  final String time;
  final String duration;
  final String status;

  AdviceBookingModel({

    required this.image,
    required this.expertName,
    required this.expertise,
    required this.rating,
    required this.fee,
    required this.date,
    required this.time,
    required this.duration,
    required this.status,

  });

}