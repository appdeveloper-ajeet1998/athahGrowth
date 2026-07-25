import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';

class AddTimeSlotDialog extends StatefulWidget {
  final Function({
  required String meetingUrl,
  required DateTime startDateTime,
  required DateTime endDateTime,
  required String description,
  }) onCreate;

  const AddTimeSlotDialog({
    super.key,
    required this.onCreate,
  });

  @override
  State<AddTimeSlotDialog> createState() =>
      _AddTimeSlotDialogState();
}

class _AddTimeSlotDialogState
    extends State<AddTimeSlotDialog> {

  final TextEditingController meetingUrlController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  DateTime? selectedDate;

  TimeOfDay? startTime;

  TimeOfDay? endTime;

  Future<void> pickDate() async {

    final date = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime.now(),
      lastDate: DateTime(2100),
    );

    if (date != null) {
      setState(() {
        selectedDate = date;
      });
    }
  }

  Future<void> pickStartTime() async {

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        startTime = time;
      });
    }
  }

  Future<void> pickEndTime() async {

    final time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (time != null) {
      setState(() {
        endTime = time;
      });
    }
  }

  void createSlot() {

    if (meetingUrlController.text.trim().isEmpty) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Enter Meeting URL"),
        ),
      );
      return;
    }

    if (selectedDate == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Select Meeting Date"),
        ),
      );
      return;
    }

    if (startTime == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Select Start Time"),
        ),
      );
      return;
    }

    if (endTime == null) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text("Select End Time"),
        ),
      );
      return;
    }

    final startDateTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      startTime!.hour,
      startTime!.minute,
    );

    final endDateTime = DateTime(
      selectedDate!.year,
      selectedDate!.month,
      selectedDate!.day,
      endTime!.hour,
      endTime!.minute,
    );

    if (endDateTime.isBefore(startDateTime)) {

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
              "End time should be after Start time"),
        ),
      );
      return;
    }

    widget.onCreate(
      meetingUrl: meetingUrlController.text.trim(),
      startDateTime: startDateTime,
      endDateTime: endDateTime,
      description: descriptionController.text.trim(),
    );

    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {

    return Dialog(

      backgroundColor: const Color(0xff1E1F25),

      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
      ),

      child: Padding(

        padding: const EdgeInsets.all(20),

        child: SingleChildScrollView(

          child: Column(

            mainAxisSize: MainAxisSize.min,

            children: [

               Text(
                "schedule_meeting".tr,
                style: TextStyle(
                  color: Color(0xffD4AF37),
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              TextField(
                controller: meetingUrlController,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "meeting_url".tr,
                  hintStyle:
                  const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Colors.black26,
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 16),

              buildDateField(),

              const SizedBox(height: 16),

              Row(

                children: [

                  Expanded(

                    child: buildTimeField(
                      title: "start_time".tr,
                      time: startTime,
                      onTap: pickStartTime,
                    ),

                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child: buildTimeField(
                      title: "end_time".tr,
                      time: endTime,
                      onTap: pickEndTime,
                    ),

                  ),

                ],

              ),

              const SizedBox(height: 16),

              TextField(
                controller: descriptionController,
                maxLines: 4,
                style: const TextStyle(color: Colors.white),
                decoration: InputDecoration(
                  hintText: "description".tr,
                  hintStyle:
                  const TextStyle(color: Colors.white54),
                  filled: true,
                  fillColor: Colors.black26,
                  border: OutlineInputBorder(
                    borderRadius:
                    BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),

              const SizedBox(height: 24),

              Row(

                children: [

                  Expanded(

                    child: OutlinedButton(

                      onPressed: () {
                        Navigator.pop(context);
                      },

                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                      ),

                      child:  Text("cancel".tr),

                    ),

                  ),

                  const SizedBox(width: 12),

                  Expanded(

                    child: ElevatedButton(

                      onPressed: createSlot,

                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xffD4AF37),
                        foregroundColor: Colors.black,
                      ),

                      child:  Text(
                        "submit".tr,
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                    ),

                  ),

                ],

              )

            ],

          ),

        ),

      ),

    );
  }

  Widget buildDateField() {

    return InkWell(

      onTap: pickDate,

      child: Container(

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(14),
        ),

        child: Row(

          children: [

            const Icon(
              Icons.calendar_month,
              color: Color(0xffD4AF37),
            ),

            const SizedBox(width: 12),

            Expanded(

              child: Text(

                selectedDate == null
                    ? "meeting_date".tr
                    : DateFormat("dd MMM yyyy")
                    .format(selectedDate!),

                style: TextStyle(
                  color: selectedDate == null
                      ? Colors.white54
                      : Colors.white,
                ),

              ),

            ),

          ],

        ),

      ),

    );
  }

  Widget buildTimeField({

    required String title,

    required TimeOfDay? time,

    required VoidCallback onTap,

  }) {

    return InkWell(

      onTap: onTap,

      child: Container(

        padding: const EdgeInsets.all(16),

        decoration: BoxDecoration(
          color: Colors.black26,
          borderRadius: BorderRadius.circular(14),
        ),

        child: Row(

          children: [

            const Icon(
              Icons.access_time,
              color: Color(0xffD4AF37),
              size: 20,
            ),

            const SizedBox(width: 8),

            Expanded(

              child: Text(

                time == null
                    ? title
                    : time.format(context),

                style: TextStyle(
                  color: time == null
                      ? Colors.white54
                      : Colors.white,
                ),

              ),

            ),

          ],

        ),

      ),

    );
  }
}