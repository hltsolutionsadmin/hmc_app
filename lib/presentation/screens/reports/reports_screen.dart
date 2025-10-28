import 'dart:io';
import 'package:flutter/material.dart';
import 'package:himanesh_medical_center/components/custom_topbar.dart';
import 'package:intl/intl.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:path_provider/path_provider.dart';
import 'package:open_file/open_file.dart';

class ReportsScreen extends StatefulWidget {
  const ReportsScreen({super.key});

  @override
  State<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends State<ReportsScreen> {
  bool isLoading = false;
  String? selectedMonth;

  // Example backend-like data
  final List<Map<String, dynamic>> testReports = [
    {
      "testName": "Complete Blood Count (CBC)",
      "result": "Normal",
      "date": "2025-10-26",
      "doctor": "Dr. R. Sharma",
    },
    {
      "testName": "Liver Function Test (LFT)",
      "result": "Slightly Elevated ALT",
      "date": "2025-10-25",
      "doctor": "Dr. R. Sharma",
    },
    {
      "testName": "Blood Sugar Fasting",
      "result": "110 mg/dL",
      "date": "2025-09-12",
      "doctor": "Dr. R. Reddy",
    },
    {
      "testName": "Vitamin D Test",
      "result": "Insufficient (20 ng/mL)",
      "date": "2025-08-20",
      "doctor": "Dr. K. Prasad",
    },
  ];

  List<Map<String, dynamic>> get filteredReports {
    if (selectedMonth == null) return testReports;
    return testReports.where((report) {
      final reportMonth =
          DateFormat('MMMM yyyy').format(DateTime.parse(report['date']));
      return reportMonth == selectedMonth;
    }).toList();
  }

  Future<void> _generateSingleReport(Map<String, dynamic> report) async {
    setState(() => isLoading = true);
    final pdf = pw.Document();

    pdf.addPage(
      pw.Page(
        margin: const pw.EdgeInsets.all(24),
        build: (pw.Context context) {
          return pw.Column(
            crossAxisAlignment: pw.CrossAxisAlignment.start,
            children: [
              pw.Center(
                child: pw.Text(
                  'Himanesh Medical Center',
                  style: pw.TextStyle(
                      fontSize: 22, fontWeight: pw.FontWeight.bold),
                ),
              ),
              pw.SizedBox(height: 10),
              pw.Center(
                child: pw.Text(
                  'Patient Test Report',
                  style: const pw.TextStyle(fontSize: 16),
                ),
              ),
              pw.Divider(),
              pw.SizedBox(height: 10),
              pw.Text('Test Name: ${report["testName"]}',
                  style: pw.TextStyle(
                      fontWeight: pw.FontWeight.bold, fontSize: 14)),
              pw.SizedBox(height: 5),
              pw.Text('Result: ${report["result"]}'),
              pw.Text('Date: ${report["date"]}'),
              pw.Text('Doctor: ${report["doctor"]}'),
              pw.SizedBox(height: 20),
              pw.Text(
                'Notes:',
                style: pw.TextStyle(fontWeight: pw.FontWeight.bold),
              ),
              pw.Text(
                  'This report is system-generated and verified by your assigned doctor.'),
              pw.SizedBox(height: 20),
              pw.Center(
                child: pw.Text(
                  'Generated on ${DateFormat('dd MMM yyyy, hh:mm a').format(DateTime.now())}',
                  style: const pw.TextStyle(fontSize: 10),
                ),
              ),
            ],
          );
        },
      ),
    );

    final dir = await getApplicationDocumentsDirectory();
    final file = File(
        "${dir.path}/${report["testName"].replaceAll(' ', '_')}_${report["date"]}.pdf");
    await file.writeAsBytes(await pdf.save());
    setState(() => isLoading = false);
    await OpenFile.open(file.path);
  }


  @override
  Widget build(BuildContext context) {
    final months = testReports
        .map((r) => DateFormat('MMMM yyyy').format(DateTime.parse(r['date'])))
        .toSet()
        .toList();

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: CustomAppBar(title: "Medical Reports", isBack: false),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            color: Colors.white,
            child: Row(
              children: [
                Expanded(
                  child: DropdownButtonFormField<String>(
                    value: selectedMonth,
                    hint: const Text("Select Month"),
                    decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 10),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    items: months
                        .map((m) => DropdownMenuItem(
                              value: m,
                              child: Text(m),
                            ))
                        .toList(),
                    onChanged: (value) {
                      setState(() => selectedMonth = value);
                    },
                  ),
                ),
                if (selectedMonth != null)
                  IconButton(
                    icon: const Icon(Icons.clear, color: Colors.redAccent),
                    onPressed: () => setState(() => selectedMonth = null),
                  ),
              ],
            ),
          ),

          Expanded(
            child: filteredReports.isEmpty
                ? const Center(
                    child: Text(
                      "No reports found for this month",
                      style: TextStyle(fontSize: 16, color: Colors.grey),
                    ),
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(16),
                    itemCount: filteredReports.length,
                    itemBuilder: (context, index) {
                      final report = filteredReports[index];
                      return Container(
                        margin: const EdgeInsets.only(bottom: 14),
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(16),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black12.withOpacity(0.05),
                              blurRadius: 6,
                              offset: const Offset(0, 3),
                            )
                          ],
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 50,
                              width: 50,
                              decoration: BoxDecoration(
                                color: Colors.blue.shade50,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Icon(Icons.biotech_outlined,
                                  color: Colors.blueAccent, size: 28),
                            ),
                            const SizedBox(width: 14),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    report["testName"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    "Result: ${report["result"]}",
                                    style: TextStyle(
                                        color: Colors.grey.shade700,
                                        fontSize: 14),
                                  ),
                                  Text(
                                    "Date: ${report["date"]}",
                                    style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12),
                                  ),
                                  Text(
                                    "Doctor: ${report["doctor"]}",
                                    style: TextStyle(
                                        color: Colors.grey.shade600,
                                        fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                            IconButton(
                              icon: const Icon(Icons.download,
                                  color: Colors.blueAccent),
                              onPressed: isLoading
                                  ? null
                                  : () => _generateSingleReport(report),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}

/// Helper Month Picker
Future<DateTime?> showMonthPicker(BuildContext context, DateTime initialDate) {
  return showDialog<DateTime>(
    context: context,
    builder: (BuildContext context) {
      DateTime selected = initialDate;
      return AlertDialog(
        title: const Text("Select Month"),
        content: SizedBox(
          height: 250,
          child: CalendarDatePicker(
            initialDate: initialDate,
            firstDate: DateTime(2023),
            lastDate: DateTime(2030),
            onDateChanged: (date) => selected = date,
          ),
        ),
        actions: [
          TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () => Navigator.pop(context, selected),
            style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8))),
            child: const Text("Select"),
          ),
        ],
      );
    },
  );
}
