import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

class ServiceHelplineScreen extends StatelessWidget {
  const ServiceHelplineScreen({super.key});

  final List<Map<String, String>> helplines = const [
    {
      "title": "national_emergency",
      "number": "112",
      "icon": "🚨",
    },
    {
      "title": "police",
      "number": "100",
      "icon": "👮",
    },
    {
      "title": "fire",
      "number": "101",
      "icon": "🔥",
    },
    {
      "title": "ambulance",
      "number": "102",
      "icon": "🚑",
    },
    {
      "title": "emergency_medical_services",
      "number": "108",
      "icon": "🏥",
    },
    {
      "title": "women_helpline",
      "number": "181",
      "icon": "👩",
    },
    {
      "title": "child_helpline",
      "number": "1098",
      "icon": "🧒",
    },
    {
      "title": "cyber_crime",
      "number": "1930",
      "icon": "💻",
    },
    {
      "title": "national_highway_emergency",
      "number": "1033",
      "icon": "🛣️",
    },
    {
      "title": "disaster_management",
      "number": "1078",
      "icon": "🌪️",
    },
    {
      "title": "district_disaster_control_room",
      "number": "1077",
      "icon": "🏢",
    },
    {
      "title": "railway_enquiry",
      "number": "139",
      "icon": "🚆",
    },
    {
      "title": "railway_security",
      "number": "182",
      "icon": "🚔",
    },
    {
      "title": "senior_citizen_helpline",
      "number": "14567",
      "icon": "👴",
    },
    {
      "title": "lpg_gas_leak",
      "number": "1906",
      "icon": "⛽",
    },
    {
      "title": "aids_helpline",
      "number": "1097",
      "icon": "❤️",
    },
  ];

  Future<void> makeCall(String number) async {
    final Uri uri = Uri(scheme: "tel", path: number);

    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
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
        title:  Text(
          "service_helpline".tr,
          style: TextStyle(
            color: Color(0xffD4AF37),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: helplines.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, index) {
          final item = helplines[index];

          return Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xff1E1F25),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: const Color(0xffD4AF37).withOpacity(.25),
              ),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 28,
                  backgroundColor:
                  const Color(0xffD4AF37).withOpacity(.15),
                  child: Text(
                    item["icon"]!,
                    style: const TextStyle(fontSize: 26),
                  ),
                ),

                const SizedBox(width: 16),

                Expanded(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        item["title"]!.tr,
                        style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(height: 5),

                      Text(
                        item["number"]!,
                        style: const TextStyle(
                          color: Color(0xffD4AF37),
                          fontWeight: FontWeight.bold,
                          fontSize: 18,
                        ),
                      ),
                    ],
                  ),
                ),

                InkWell(
                  borderRadius: BorderRadius.circular(50),
                  onTap: () => makeCall(item["number"]!),
                  child: Container(
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xffD4AF37),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: const Icon(
                      Icons.call,
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}