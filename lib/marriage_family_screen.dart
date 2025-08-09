import 'package:flutter/material.dart';

class MarriageFamilyScreen extends StatefulWidget {
  const MarriageFamilyScreen({Key? key}) : super(key: key);

  @override
  State<MarriageFamilyScreen> createState() => _MarriageFamilyScreenState();
}

class _MarriageFamilyScreenState extends State<MarriageFamilyScreen> {
  String? maritalStatus = 'Never Married';
  String? haveChildren;
  String? wantChildren;
  String? willingToRelocate;

  Widget buildToggleButton(String label, String? selectedValue, Function(String) onSelect) {
    final isSelected = label == selectedValue;
    return Expanded(
      child: GestureDetector(
        onTap: () => onSelect(label),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 12),
          margin: const EdgeInsets.symmetric(horizontal: 5),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFFD7BFAE) : Colors.transparent,
            border: Border.all(color: const Color(0xFFB89C7D)),
            borderRadius: BorderRadius.circular(20),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : const Color(0xFFB89C7D),
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  Widget buildQuestion(String question, String? selectedValue, Function(String) onSelect) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(question, style: TextStyle(fontSize: 16, color: Colors.brown[700])),
        const SizedBox(height: 8),
        Row(
          children: [
            buildToggleButton('Yes', selectedValue, onSelect),
            buildToggleButton('No', selectedValue, onSelect),
          ],
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF9F4),
        elevation: 0,
        leading: const BackButton(color: Colors.brown),
        title: const Text(
          'Marriage & Family',
          style: TextStyle(color: Color.fromARGB(255, 12, 12, 12), fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tell us about your marital status and family plans.*',
              style: TextStyle(color: Color.fromARGB(255, 23, 19, 17)),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                buildToggleButton('Never Married', maritalStatus, (val) {
                  setState(() => maritalStatus = val);
                }),
                buildToggleButton('Divorced', maritalStatus, (val) {
                  setState(() => maritalStatus = val);
                }),
                buildToggleButton('Widowed', maritalStatus, (val) {
                  setState(() => maritalStatus = val);
                }),
              ],
            ),
            const SizedBox(height: 30),
            buildQuestion('Do you have children?', haveChildren, (val) {
              setState(() => haveChildren = val);
            }),
            buildQuestion('Do you want children in the future?', wantChildren, (val) {
              setState(() => wantChildren = val);
            }),
            buildQuestion('Are you willing to relocate for marriage?', willingToRelocate, (val) {
              setState(() => willingToRelocate = val);
            }),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFFB89C7D),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 18),
                ),
                onPressed: () {
                  // ✅ Navigate to the Interests & Personality screen
                  Navigator.pushNamed(context, '/interests-personality');
                },
                child: const Text(
                  'Next',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
