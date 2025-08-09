import 'package:flutter/material.dart';
import 'about_yourself_screen.dart'; // Import the about yourself screen

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  String? selectedAccountType;
  String? selectedLocation;

  final List<String> locations = [
    'Karachi, Pakistan',
    'Lahore, Pakistan',
    'Islamabad, Pakistan',
    'Other',
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      routes: {
        '/about-yourself': (context) => const AboutYourselfScreen(), // ✅ Route added
      },
      home: Scaffold(
        backgroundColor: const Color(0xFFFFFBF8),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 12),
                const Text(
                  "Welcome to Nikah Plus",
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  "Let’s create your profile to find your perfect match. This will take about 5 – 7 minutes.",
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 24),
                const Text(
                  "I am creating an account",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 12),
                _buildAccountOption(
                  value: 'myself',
                  icon: Icons.person_outline,
                  title: 'For Myself',
                  subtitle: 'I am looking for a spouse',
                ),
                const SizedBox(height: 12),
                _buildAccountOption(
                  value: 'wali',
                  icon: Icons.group_outlined,
                  title: 'As a Wali/Guardian',
                  subtitle: 'What’s your gender?*',
                ),
                const SizedBox(height: 12),
                _buildAccountOption(
                  value: 'mother',
                  icon: Icons.lock_outline,
                  title: 'As a Mother',
                  subtitle: 'What’s your gender?*',
                ),
                const SizedBox(height: 24),
                const Text(
                  "Where do you live?",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Colors.black87,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey.shade300),
                  ),
                  child: DropdownButtonFormField<String>(
                    value: selectedLocation,
                    isExpanded: true,
                    hint: const Text("City, Country*"),
                    decoration: const InputDecoration(border: InputBorder.none),
                    icon: const Icon(Icons.keyboard_arrow_down),
                    items: locations.map((location) {
                      return DropdownMenuItem<String>(
                        value: location,
                        child: Text(location),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedLocation = value;
                      });
                    },
                  ),
                ),
                const Spacer(),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton(
                    onPressed: () {
                      if (selectedAccountType != null &&
                          selectedLocation != null) {
                        Navigator.pushNamed(context, '/about-yourself'); // ✅ Named route used
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Please complete all fields')),
                        );
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFBFA278),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Next",
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w600,
                        letterSpacing: 0.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAccountOption({
    required String value,
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    bool isSelected = selectedAccountType == value;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAccountType = value;
        });
      },
      child: Container(
        decoration: BoxDecoration(
          color: isSelected ? const Color(0xFFF3EBE3) : Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected ? const Color(0xFFBFA278) : Colors.grey.shade300,
            width: 1.5,
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? const Color(0xFFBFA278) : Colors.grey,
              size: 28,
            ),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    color: isSelected ? const Color(0xFFBFA278) : Colors.black,
                    fontWeight: FontWeight.w600,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: TextStyle(
                    color: isSelected ? Colors.black87 : Colors.black54,
                    fontSize: 12,
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
