import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:himanesh_medical_center/components/custom_button.dart';
import 'package:himanesh_medical_center/components/custom_topbar.dart';
import 'package:himanesh_medical_center/presentation/screens/booking/widgets/address_details_widget.dart';
import 'package:himanesh_medical_center/presentation/screens/booking/widgets/service_type_widget.dart';
import 'package:himanesh_medical_center/presentation/screens/booking/widgets/time_slot_widget.dart';
import 'package:himanesh_medical_center/presentation/screens/payment/payment_screen.dart';

class BookingScreen extends StatefulWidget {
  const BookingScreen({super.key});

  @override
  State<BookingScreen> createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  int selectedService = 0;
  int selectedDay = 0;
  int? selectedTimeSlot;

  final List<Map<String, dynamic>> serviceTypes = [
    {
      "title": "Home Visit",
      "subtitle": "Sample collection at your doorstep",
      "tag": "FREE",
      "time": "6 AM - 10 PM",
      "icon": Icons.home_rounded,
    },
    {
      "title": "Visit Center",
      "subtitle": "Visit our nearest lab center",
      "tag": "10% OFF",
      "time": "7 AM - 11 PM",
      "icon": Icons.local_hospital_rounded,
    },
  ];

  final List<String> timeSlots = [
    "6:00 AM",
    "8:00 AM",
    "10:00 AM",
    "2:00 PM",
    "4:00 PM",
    "6:00 PM",
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff9f9fb),
      appBar: CustomAppBar(title: "Book Appointment"),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ---------- SERVICE TYPE ----------
            Text(
              "Choose Service Type",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            ...List.generate(
              serviceTypes.length,
              (index) => ServiceTypeWidget(
                data: serviceTypes[index],
                isSelected: selectedService == index,
                onTap: () {
                  setState(() {
                    selectedService = index;
                  });
                },
              ),
            ),

            const SizedBox(height: 24),

            // ---------- CONDITIONAL ADDRESS DETAILS ----------
            if (selectedService == 0) ...[
              Text(
                "Address Details",
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600,
                  fontSize: 16,
                ),
              ),
              const SizedBox(height: 12),
              const AddressDetailsWidget(),
              const SizedBox(height: 24),
            ],

            // ---------- TIME SLOT ----------
            Text(
              "Select Time Slot",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            TimeSlotWidget(
              timeSlots: timeSlots,
              selectedDay: selectedDay,
              selectedTimeSlot: selectedTimeSlot,
              onDayChange: (day) => setState(() => selectedDay = day),
              onTimeSelect: (index) => setState(() => selectedTimeSlot = index),
            ),
            const SizedBox(height: 24),
            CustomButton(
                buttonText: "Book Appointment",
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PaymentScreen(
                                totalAmount: 2000,
                              )));
                }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}
