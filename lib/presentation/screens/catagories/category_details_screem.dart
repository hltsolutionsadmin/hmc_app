import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:himanesh_medical_center/presentation/screens/booking/booking_screen.dart';

class CategoryDetailScreen extends StatefulWidget {
  const CategoryDetailScreen({super.key});

  @override
  State<CategoryDetailScreen> createState() => _CategoryDetailScreenState();
}

class _CategoryDetailScreenState extends State<CategoryDetailScreen> {
  final List<Map<String, dynamic>> tests = [
    {
      "title": "CBC Test",
      "subtitle": "Complete Blood Count",
      "price": 299,
      "color": Colors.redAccent,
    },
    {
      "title": "Blood Sugar",
      "subtitle": "Fasting & PP",
      "price": 199,
      "color": Colors.green,
    },
    {
      "title": "Lipid Profile",
      "subtitle": "Cholesterol Check",
      "price": 399,
      "color": Colors.deepPurple,
    },
    {
      "title": "Thyroid Test",
      "subtitle": "TSH, T3, T4",
      "price": 499,
      "color": Colors.orange,
    },
  ];

  final List<Map<String, dynamic>> selectedTests = [];

  void toggleTestSelection(Map<String, dynamic> test) {
    setState(() {
      if (selectedTests.contains(test)) {
        selectedTests.remove(test);
      } else {
        selectedTests.add(test);
      }
    });
  }

  int get totalAmount =>
      selectedTests.fold(0, (sum, test) => sum + (test['price'] as int));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: Text(
          "Lab Tests",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            childAspectRatio: 0.95,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
          ),
          itemCount: tests.length,
          itemBuilder: (context, index) {
            final test = tests[index];
            final isSelected = selectedTests.contains(test);
            return TestCard(
              title: test['title'],
              subtitle: test['subtitle'],
              price: test['price'],
              color: test['color'],
              isSelected: isSelected,
              onAdd: () => toggleTestSelection(test),
            );
          },
        ),
      ),

      // Floating button to navigate to SelectedTestsScreen
      floatingActionButton: selectedTests.isNotEmpty
          ? FloatingActionButton.extended(
              backgroundColor: Colors.teal.shade600,
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SelectedTestsScreen(
                      selectedTests: selectedTests,
                      totalAmount: totalAmount,
                      onRemove: (test) {
                        toggleTestSelection(test);
                        Navigator.pop(context);
                      },
                    ),
                  ),
                ).then((_) => setState(() {}));
              },
              label: Text(
                "View Selected (${selectedTests.length})",
                style: GoogleFonts.poppins(color: Colors.white),
              ),
              icon:
                  const Icon(Icons.shopping_bag_outlined, color: Colors.white),
            )
          : null,
    );
  }
}

// 🧱 --- Test Card Widget ---
class TestCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final int price;
  final Color color;
  final bool isSelected;
  final VoidCallback onAdd;

  const TestCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.price,
    required this.color,
    required this.isSelected,
    required this.onAdd,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade300,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: color.withOpacity(0.15),
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.favorite, color: color, size: 28),
            ),
            Text(
              title,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                fontSize: 16,
                color: Colors.black87,
              ),
            ),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontSize: 13,
                color: Colors.grey[600],
              ),
            ),
            Text(
              "₹$price",
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w600,
                color: Colors.teal.shade700,
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor:
                    isSelected ? Colors.teal.shade600 : Colors.blueAccent,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                padding:
                    const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              ),
              onPressed: onAdd,
              child: Text(
                isSelected ? "Added" : "Add",
                style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// 🧾 --- New Selected Tests Screen ---
class SelectedTestsScreen extends StatelessWidget {
  final List<Map<String, dynamic>> selectedTests;
  final int totalAmount;
  final Function(Map<String, dynamic>) onRemove;

  const SelectedTestsScreen({
    super.key,
    required this.selectedTests,
    required this.totalAmount,
    required this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),
      appBar: AppBar(
        title: Text(
          "Selected Tests",
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.w600,
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 1,
        iconTheme: const IconThemeData(color: Colors.black87),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: selectedTests.length,
                itemBuilder: (context, index) {
                  final test = selectedTests[index];
                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.shade300,
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Row(
                      children: [
                        Icon(Icons.favorite, color: test['color'], size: 26),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                test['title'],
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w600,
                                  fontSize: 15,
                                ),
                              ),
                              Text(
                                test['subtitle'],
                                style: GoogleFonts.poppins(
                                  fontSize: 13,
                                  color: Colors.grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                        Text(
                          "₹${test['price']}",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            color: Colors.teal.shade700,
                          ),
                        ),
                        IconButton(
                          icon:
                              const Icon(Icons.close, color: Colors.redAccent),
                          onPressed: () => onRemove(test),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            const Divider(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "Total Amount",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                ),
                Text(
                  "₹$totalAmount",
                  style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w700,
                    fontSize: 18,
                    color: Colors.teal.shade700,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.teal.shade600,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                minimumSize: const Size(double.infinity, 50),
              ),
              onPressed: () {
                Navigator.push(context, MaterialPageRoute(builder: (_) => BookingScreen()));
              },
              child: Text(
                "Proceed to Book",
                style: GoogleFonts.poppins(
                    fontWeight: FontWeight.w600, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
