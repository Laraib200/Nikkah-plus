import 'package:flutter/material.dart';
import 'birthday_screen.dart'; // Make sure the file path is correct

class AboutYourselfScreen extends StatefulWidget {
  const AboutYourselfScreen({Key? key}) : super(key: key);

  @override
  State<AboutYourselfScreen> createState() => _AboutYourselfScreenState();
}

class _AboutYourselfScreenState extends State<AboutYourselfScreen> {
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController middleNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController nickNameController = TextEditingController();

  String selectedGender = '';

  final Color activeColor = const Color(0xFFB89C7D);
  final Color disabledColor = const Color(0xFFDDD5CC);

  bool get isFormValid {
    return firstNameController.text.trim().isNotEmpty &&
        lastNameController.text.trim().isNotEmpty &&
        selectedGender.isNotEmpty;
  }

  void _updateState() {
    setState(() {});
  }

  Widget buildTextField(String label, TextEditingController controller) {
    return TextField(
      controller: controller,
      onChanged: (_) => _updateState(),
      decoration: InputDecoration(
        hintText: label,
        filled: true,
        fillColor: Colors.white,
        contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 20),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: const BorderSide(color: Colors.transparent),
        ),
      ),
    );
  }

  Widget buildGenderButton(String gender) {
    final isSelected = selectedGender == gender;
    return Expanded(
      child: GestureDetector(
        onTap: () {
          setState(() {
            selectedGender = gender;
          });
        },
        child: Container(
          height: 50,
          margin: const EdgeInsets.symmetric(horizontal: 6),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFFDDD5CC)),
            borderRadius: BorderRadius.circular(30),
            color: isSelected ? activeColor : Colors.transparent,
          ),
          child: Center(
            child: Text(
              gender,
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black87,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    firstNameController.dispose();
    middleNameController.dispose();
    lastNameController.dispose();
    nickNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF7F2),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF7F2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          "Tell Us More About Yourself",
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold, fontSize: 16),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Add Your Full Name*", style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 12),
            buildTextField("First Name*", firstNameController),
            const SizedBox(height: 10),
            buildTextField("Middle Name", middleNameController),
            const SizedBox(height: 10),
            buildTextField("Last Name*", lastNameController),
            const SizedBox(height: 20),

            const Text("Do you have any Nick Name?"),
            const SizedBox(height: 12),
            buildTextField("Nick Name", nickNameController),
            const SizedBox(height: 20),

            const Text("What's your gender?*", style: TextStyle(fontWeight: FontWeight.w500)),
            const SizedBox(height: 12),
            Row(
              children: [
                buildGenderButton("Male"),
                buildGenderButton("Female"),
              ],
            ),
            const Spacer(),

            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: isFormValid
                    ? () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BirthdayScreen(), // ✅ No const to avoid error
                          ),
                        );
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFormValid ? activeColor : disabledColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Next",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

