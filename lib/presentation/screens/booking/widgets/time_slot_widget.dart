import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TimeSlotWidget extends StatelessWidget {
  final List<String> timeSlots;
  final int selectedDay;
  final int? selectedTimeSlot;
  final ValueChanged<int> onDayChange;
  final ValueChanged<int> onTimeSelect;

  const TimeSlotWidget({
    super.key,
    required this.timeSlots,
    required this.selectedDay,
    required this.selectedTimeSlot,
    required this.onDayChange,
    required this.onTimeSelect,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(child: _dayChip("Today", 0)),
              const SizedBox(width: 10),
              Expanded(child: _dayChip("Tomorrow", 1)),
            ],
          ),

          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            alignment: WrapAlignment.start, 
            children: List.generate(timeSlots.length, (index) {
              final isSelected = selectedTimeSlot == index;
              return GestureDetector(
                onTap: () => onTimeSelect(index),
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeInOut,
                  width: 80, 
                  height: 40,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.green.shade50
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? Colors.green : Colors.grey.shade300,
                      width: isSelected ? 1.5 : 1,
                    ),
                  ),
                  child: Text(
                    timeSlots[index],
                    style: GoogleFonts.poppins(
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w500,
                      color:
                          isSelected ? Colors.green.shade800 : Colors.black87,
                      fontSize: 13,
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }

  Widget _dayChip(String label, int dayIndex) {
    final bool active = selectedDay == dayIndex;

    return GestureDetector(
      onTap: () => onDayChange(dayIndex),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeInOut,
        height: 45,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(
            color: active ? Colors.blue.shade700 : Colors.grey.shade300,
          ),
        ),
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: GoogleFonts.poppins(
            color: active ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w600,
            fontSize: 14,
          ),
        ),
      ),
    );
  }

}
