import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:himanesh_medical_center/presentation/screens/catagories/category_details_screem.dart';

class TestCategoriesScreen extends StatefulWidget {
  const TestCategoriesScreen({super.key});

  @override
  State<TestCategoriesScreen> createState() => _TestCategoriesScreenState();
}

class _TestCategoriesScreenState extends State<TestCategoriesScreen> {
  final List<Map<String, dynamic>> testCategories = [
    {
      "title": "Blood Tests",
      "subtitle": "CBC, Sugar, Cholesterol",
      "price": "₹299 onwards",
      "icon": Icons.bloodtype,
      "color": Colors.redAccent,
    },
    {
      "title": "Urine Tests",
      "subtitle": "Routine, Microscopy",
      "price": "₹199 onwards",
      "icon": Icons.science,
      "color": Colors.amber,
    },
    {
      "title": "Full Body Checkup",
      "subtitle": "Complete health package",
      "price": "₹1,999 onwards",
      "icon": Icons.health_and_safety,
      "color": Colors.greenAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,
        centerTitle: true,
        title: Text(
          "Test Categories",
          style: GoogleFonts.poppins(
            color: Colors.black87,
            fontWeight: FontWeight.w700,
            fontSize: 22,
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        child: ListView.separated(
          itemCount: testCategories.length,
          separatorBuilder: (_, __) => const SizedBox(height: 12),
          itemBuilder: (context, index) {
            final item = testCategories[index];
            return _buildCategoryCard(item);
          },
        ),
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: Colors.teal,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        icon: const Icon(Icons.add),
        label: Text(
          "Add Category",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        onPressed: () {
          // Navigate to add/modify category screen
        },
      ),
    );
  }

  Widget _buildCategoryCard(Map<String, dynamic> item) {
    return InkWell(
      borderRadius: BorderRadius.circular(20),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => CategoryDetailScreen(
            
            ),
          ),
        );
      },

      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.grey.shade300,
              blurRadius: 12,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: item['color'].withOpacity(0.2),
                shape: BoxShape.circle,
              ),
              child: Icon(item['icon'], color: item['color'], size: 28),
            ),
            const SizedBox(width: 18),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['title'],
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    item['subtitle'],
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Text(
              item['price'],
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 14,
                color: Colors.teal.shade700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
