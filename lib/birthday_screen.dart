import 'package:flutter/material.dart';
import 'upload_photos_screen.dart'; // ✅ Route imported

class BirthdayScreen extends StatefulWidget {
  const BirthdayScreen({Key? key}) : super(key: key);

  @override
  State<BirthdayScreen> createState() => _BirthdayScreenState();
}

class _BirthdayScreenState extends State<BirthdayScreen> {
  int selectedDay = 4;
  String selectedMonth = 'December';
  int selectedYear = 1994;

  final List<int> days = List.generate(31, (index) => index + 1);
  final List<String> months = [
    'January', 'February', 'March', 'April', 'May', 'June',
    'July', 'August', 'September', 'October', 'November', 'December'
  ];
  final List<int> years = List.generate(50, (index) => 1980 + index);

  final FixedExtentScrollController dayController = FixedExtentScrollController(initialItem: 3);
  final FixedExtentScrollController monthController = FixedExtentScrollController(initialItem: 11);
  final FixedExtentScrollController yearController = FixedExtentScrollController(initialItem: 14);

  int calculateAge(int year) {
    final now = DateTime.now();
    return now.year - year;
  }

  @override
  void dispose() {
    dayController.dispose();
    monthController.dispose();
    yearController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final age = calculateAge(selectedYear);
    const Color highlightColor = Color(0xFFB89C7D);
    const Color textColor = Colors.black54;

    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F2),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 16),
              GestureDetector(
                onTap: () => Navigator.pop(context),
                child: const Icon(Icons.arrow_back, size: 28),
              ),
              const SizedBox(height: 16),
              const Text(
                "Tell Us More About Yourself",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                "Add Your Birthdate*",
                style: TextStyle(
                  fontSize: 16,
                  color: textColor,
                ),
              ),
              const SizedBox(height: 16),
              Container(
                height: 160,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    // Day Picker
                    Expanded(
                      child: ListWheelScrollView.useDelegate(
                        controller: dayController,
                        itemExtent: 40,
                        onSelectedItemChanged: (index) {
                          setState(() => selectedDay = days[index]);
                        },
                        physics: const FixedExtentScrollPhysics(),
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: days.length,
                          builder: (context, index) {
                            final day = days[index];
                            final isSelected = day == selectedDay;
                            return Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected ? highlightColor : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  day.toString(),
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: isSelected ? Colors.white : Colors.black45,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    // Month Picker
                    Expanded(
                      child: ListWheelScrollView.useDelegate(
                        controller: monthController,
                        itemExtent: 40,
                        onSelectedItemChanged: (index) {
                          setState(() => selectedMonth = months[index]);
                        },
                        physics: const FixedExtentScrollPhysics(),
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: months.length,
                          builder: (context, index) {
                            final month = months[index];
                            final isSelected = month == selectedMonth;
                            return Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected ? highlightColor : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  month,
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: isSelected ? Colors.white : Colors.black45,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    // Year Picker
                    Expanded(
                      child: ListWheelScrollView.useDelegate(
                        controller: yearController,
                        itemExtent: 40,
                        onSelectedItemChanged: (index) {
                          setState(() => selectedYear = years[index]);
                        },
                        physics: const FixedExtentScrollPhysics(),
                        childDelegate: ListWheelChildBuilderDelegate(
                          childCount: years.length,
                          builder: (context, index) {
                            final year = years[index];
                            final isSelected = year == selectedYear;
                            return Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: isSelected ? highlightColor : Colors.transparent,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text(
                                  year.toString(),
                                  style: TextStyle(
                                    fontSize: 18,
                                    color: isSelected ? Colors.white : Colors.black45,
                                    fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
                                  ),
                                ),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 12),
              Center(
                child: Text(
                  "You are $age years old",
                  style: TextStyle(
                    fontSize: 14,
                    color: highlightColor.withOpacity(0.7),
                  ),
                ),
              ),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const UploadPhotosScreen()), // ✅ Route used here
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: highlightColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Next",
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
