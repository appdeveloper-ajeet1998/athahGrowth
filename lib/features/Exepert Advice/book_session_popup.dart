import 'package:athah_growth/features/core/controller/adviceController/advice_conroller.dart';
import 'package:athah_growth/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart' show Get;
import 'package:intl/intl.dart';

class BookSessionPopup extends StatefulWidget {
  final String expertId;
  final String fee;
  const BookSessionPopup( {super.key,required this.expertId,required this.fee});

  @override
  State<BookSessionPopup> createState() =>
      _BookSessionPopupState();
}

class _BookSessionPopupState
    extends State<BookSessionPopup> {
  AdviceController controller=Get.put(AdviceController());

  DateTime selectedDate = DateTime.now();

  String selectedTime = "";

  final List<String> timeSlots = [
    "09:00 AM",
    "10:00 AM",
    "11:00 AM",
    "12:00 PM",
    "02:00 PM",
    "03:00 PM",
    "04:00 PM",
    "05:00 PM",
    "06:00 PM",
  ];

  Future<void> pickDate() async {

    DateTime? date =
    await showDatePicker(
      context: context,
      firstDate: DateTime.now(),
      lastDate:
      DateTime.now().add(
        const Duration(days: 90),
      ),
      initialDate: selectedDate,
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(20),

      decoration: const BoxDecoration(
        color: Color(0xff1E1F25),

        borderRadius: BorderRadius.vertical(
          top: Radius.circular(30),
        ),
      ),

      child: Column(
        mainAxisSize: MainAxisSize.min,

        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [

          Center(
            child: Container(
              width: 50,
              height: 5,
              decoration: BoxDecoration(
                color: Colors.white24,
                borderRadius:
                BorderRadius.circular(10),
              ),
            ),
          ),

          const SizedBox(height: 20),

          const Text(
            "Book Consultation",
            style: TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          const Text(
            "Select your preferred date & time",
            style: TextStyle(
              color: Colors.white60,
            ),
          ),

          const SizedBox(height: 25),

          /// DATE

          const Text(
            "Select Date",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 10),

          InkWell(
            onTap: pickDate,

            child: Container(
              padding:
              const EdgeInsets.symmetric(
                horizontal: 16,
                vertical: 14,
              ),

              decoration: BoxDecoration(
                color: const Color(
                  0xff2A2B31,
                ),
                borderRadius:
                BorderRadius.circular(16),
              ),

              child: Row(
                children: [

                  const Icon(
                    Icons.calendar_month,
                    color: Color(0xffD4AF37),
                  ),

                  const SizedBox(width: 12),

                  Text(
                    DateFormat(
                      "dd MMM yyyy",
                    ).format(selectedDate),

                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 25),

          const Text(
            "Available Time Slots",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 12),

          Wrap(
            spacing: 10,
            runSpacing: 10,

            children:
            timeSlots.map((time) {

              bool selected =
                  selectedTime == time;

              return GestureDetector(
                onTap: () {
                  setState(() {
                    selectedTime = time;
                  });
                },

                child: Container(
                  padding:
                  const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 10,
                  ),

                  decoration: BoxDecoration(
                    color: selected
                        ? const Color(
                        0xffD4AF37)
                        : const Color(
                        0xff2A2B31),

                    borderRadius:
                    BorderRadius.circular(
                        30),
                  ),

                  child: Text(
                    time,
                    style: TextStyle(
                      color: selected
                          ? Colors.black
                          : Colors.white,
                      fontWeight:
                      FontWeight.w600,
                    ),
                  ),
                ),
              );
            }).toList(),
          ),

          const SizedBox(height: 25),

          Container(
            padding: const EdgeInsets.all(16),

            decoration: BoxDecoration(
              color: const Color(
                0xff2A2B31,
              ),
              borderRadius:
              BorderRadius.circular(16),
            ),

            child:  Row(
              children: [

                Icon(
                  Icons.currency_rupee,
                  color: Color(0xffD4AF37),
                ),

                SizedBox(width: 8),

                Text(
                  "Consultation Fee: ₹${widget.fee}",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight:
                    FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 25),

          SizedBox(
            width: double.infinity,
            height: 56,

            child: ElevatedButton(
              onPressed: () {
                if (selectedTime.isEmpty) {
                  Utils.showError("Please select time slot !");

                  return;
                }

                print(selectedDate.toString() +", "+selectedTime);
                controller.bookExpertApi(selectedTime.toString(),widget.expertId, selectedDate.toString());


                /// BOOK SESSION API
              },

              style:
              ElevatedButton.styleFrom(
                backgroundColor:
                const Color(
                  0xffD4AF37,
                ),

                shape:
                RoundedRectangleBorder(
                  borderRadius:
                  BorderRadius.circular(
                    16,
                  ),
                ),
              ),

              child: const Text(
                "Book Session",
                style: TextStyle(
                  color: Colors.black,
                  fontWeight:
                  FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
          ),

          SizedBox(
            height:
            MediaQuery.of(context)
                .padding
                .bottom,
          ),
        ],
      ),
    );
  }
}