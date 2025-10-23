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
        children: [
          Row(
            children: [
              _dayChip("Today", 0),
              const SizedBox(width: 8),
              _dayChip("Tomorrow", 1),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 10,
            runSpacing: 10,
            children: List.generate(timeSlots.length, (index) {
              final isSelected = selectedTimeSlot == index;
              return GestureDetector(
                onTap: () => onTimeSelect(index),
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.green.shade50
                        : Colors.grey.shade100,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: isSelected ? Colors.green : Colors.grey.shade300,
                    ),
                  ),
                  child: Text(
                    timeSlots[index],
                    style: GoogleFonts.poppins(
                      fontWeight:
                          isSelected ? FontWeight.w600 : FontWeight.w400,
                      color: isSelected ? Colors.green : Colors.black87,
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
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade200,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            color: active ? Colors.white : Colors.black87,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
