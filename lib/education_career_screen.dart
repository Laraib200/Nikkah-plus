import 'package:flutter/material.dart';

class EducationCareerScreen extends StatefulWidget {
  const EducationCareerScreen({super.key});

  @override
  State<EducationCareerScreen> createState() => _EducationCareerScreenState();
}

class _EducationCareerScreenState extends State<EducationCareerScreen> {
  String? selectedEducation;
  String? selectedProfession;
  String? selectedEthnicity;

  final List<String> educationOptions = [
    'High School',
    'Bachelor\'s',
    'Master\'s',
    'PhD',
    'Other',
  ];

  final List<String> professionOptions = [
    'Engineer',
    'Doctor',
    'Teacher',
    'Business',
    'Freelancer',
    'Other',
  ];

  final List<String> ethnicityOptions = [
    'Asian',
    'African',
    'Middle Eastern',
    'Caucasian',
    'Other',
  ];

  Map<String, bool> languages = {
    'Arabic': false,
    'Urdu': false,
    'Turkish': false,
    'Spanish': false,
    'English': false,
    'French': false,
    'Farsi': false,
    'Bengali': false,
  };

  bool isFormFilled() {
    return selectedEducation != null &&
        selectedProfession != null &&
        selectedEthnicity != null;
  }

  final Color buttonColor = const Color(0xFFB89C7D); // ✅ Button color

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF8F4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Education & Career',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tell us about your educational background and professional life.*',
              style: TextStyle(color: Colors.brown),
            ),
            const SizedBox(height: 20),

            // Education Dropdown
            const Text("Education Level"),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration(),
              value: selectedEducation,
              items: educationOptions
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) => setState(() {
                selectedEducation = value;
              }),
            ),

            const SizedBox(height: 15),

            // Profession Dropdown
            const Text("Profession"),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration(),
              value: selectedProfession,
              items: professionOptions
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) => setState(() {
                selectedProfession = value;
              }),
            ),

            const SizedBox(height: 15),

            // Ethnicity Dropdown
            const Text("Ethnicity"),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration(),
              value: selectedEthnicity,
              items: ethnicityOptions
                  .map((e) => DropdownMenuItem(value: e, child: Text(e)))
                  .toList(),
              onChanged: (value) => setState(() {
                selectedEthnicity = value;
              }),
            ),

            const SizedBox(height: 20),

            // Languages Checkboxes
            const Text("Languages you know"),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 0,
              children: languages.keys.map((lang) {
                return SizedBox(
                  width: 130,
                  child: CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    dense: true,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(lang, style: const TextStyle(fontSize: 14)),
                    value: languages[lang],
                    onChanged: (val) {
                      setState(() {
                        languages[lang] = val!;
                      });
                    },
                  ),
                );
              }).toList(),
            ),

            const Spacer(),

            // Next Button
            Center(
              child: SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: isFormFilled()
                      ? () {
                          Navigator.pushNamed(context, '/marriage-family');
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        isFormFilled() ? buttonColor : buttonColor.withOpacity(0.5),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    "Next",
                    style: TextStyle(fontSize: 18, color: Colors.white),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration() {
    return InputDecoration(
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(30),
        borderSide: BorderSide.none,
      ),
    );
  }
}
