import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:himanesh_medical_center/components/custom_topbar.dart';
import 'category_details_screem.dart';

class Dashboard extends StatefulWidget {
  const Dashboard({super.key});

  @override
  State<Dashboard> createState() => _DashboardState();
}

class _DashboardState extends State<Dashboard> {
  final List<Map<String, dynamic>> labServices = [
    {
      "title": "Blood Analysis",
      "subtitle": "CBC, Lipid, Hemoglobin",
      "icon": Icons.bloodtype_rounded,
      "color": Colors.redAccent,
    },
    {
      "title": "Urine Test",
      "subtitle": "Routine, Microscopy",
      "icon": Icons.science_rounded,
      "color": Colors.orangeAccent,
    },
    {
      "title": "Heart Checkup",
      "subtitle": "ECG, Cholesterol",
      "icon": Icons.favorite_rounded,
      "color": Colors.pinkAccent,
    },
    {
      "title": "Full Body Package",
      "subtitle": "Comprehensive Screening",
      "icon": Icons.local_hospital_rounded,
      "color": Colors.teal,
    },
  ];

  final List<Map<String, dynamic>> healthTips = [
    {
      "tip": "Drink 2-3 litres of water daily to flush out toxins.",
      "icon": Icons.water_drop_rounded,
      "color": Colors.lightBlueAccent,
    },
    {
      "tip": "Get your cholesterol checked every 6 months.",
      "icon": Icons.monitor_heart_rounded,
      "color": Colors.pinkAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff7f9fb),
      appBar: const CustomAppBar(
        title: "Himanesh Medical Center",
        isBack: false,
        actions: [
          Icon(
            Icons.shopping_cart_outlined,
            size: 26,
            color: Colors.black87,
          ),
          SizedBox(
            width: 10,
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildWelcomeBanner(),
            const SizedBox(height: 20),
            _sectionHeader("Lab Services"),
            const SizedBox(height: 10),
            _buildServiceGrid(),
            const SizedBox(height: 25),
            const SizedBox(height: 10),
            _sectionHeader("Daily Health Tips"),
            const SizedBox(height: 10),
            _buildHealthTips(),
            const SizedBox(height: 35),
          ],
        ),
      ),
      
    );
  }

  Widget _buildWelcomeBanner() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xffb2fefa), Color(0xff0ed2f7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.teal.withOpacity(0.2),
            blurRadius: 12,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 28,
            backgroundColor: Colors.white,
            child: Icon(Icons.person_outline_rounded,
                color: Colors.teal.shade700, size: 30),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Welcome back, Jagadeesh 👋",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.teal.shade900,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Your lab is performing at 97% efficiency this week!",
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    color: Colors.grey.shade800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionHeader(String title) {
    return Text(
      title,
      style: GoogleFonts.poppins(
        fontWeight: FontWeight.w600,
        fontSize: 18,
        color: Colors.black87,
      ),
    );
  }

  Widget _buildServiceGrid() {
    return LayoutBuilder(
      builder: (context, constraints) {
        const itemHeight = 150.0;
        final rowCount = (labServices.length / 2).ceil();
        final gridHeight = (itemHeight + 8) * rowCount;

        return SizedBox(
          height: gridHeight,
          child: GridView.builder(
            itemCount: labServices.length,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisExtent: 150,
              crossAxisSpacing: 14,
              mainAxisSpacing: 14,
            ),
            itemBuilder: (context, index) {
              final item = labServices[index];
              return GestureDetector(
                onTap: () => Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (_) => const CategoryDetailScreen()),
                ),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.shade300,
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CircleAvatar(
                        radius: 26,
                        backgroundColor: item['color'].withOpacity(0.15),
                        child:
                            Icon(item['icon'], color: item['color'], size: 28),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        item['title'],
                        style: GoogleFonts.poppins(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        item['subtitle'],
                        textAlign: TextAlign.center,
                        style: GoogleFonts.poppins(
                          fontSize: 12,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  Widget _buildHealthTips() {
    return Column(
      children: healthTips.map((tip) {
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.shade200,
                blurRadius: 8,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: Row(
            children: [
              CircleAvatar(
                backgroundColor: tip['color'].withOpacity(0.15),
                child: Icon(tip['icon'], color: tip['color'], size: 26),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Text(
                  tip['tip'],
                  style: GoogleFonts.poppins(
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: Colors.grey.shade800,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}
