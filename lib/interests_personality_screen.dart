import 'package:flutter/material.dart';

class InterestsPersonalityScreen extends StatefulWidget {
  const InterestsPersonalityScreen({super.key});

  @override
  State<InterestsPersonalityScreen> createState() =>
      _InterestsPersonalityScreenState();
}

class _InterestsPersonalityScreenState
    extends State<InterestsPersonalityScreen> {
  final Color primaryColor = const Color(0xFFB89C7D); // Button and highlight color

  Map<String, bool> interests = {
    'Reading': false,
    'Cooking': false,
    'Art': false,
    'Nature': false,
    'Volunteering': false,
    'Fitness': false,
    'Writing': false,
    'Family Activities': false,
    'Traveling': false,
    'Sports': false,
    'Music': false,
    'Technology': false,
    'Islamic Studies': false,
    'Photography': false,
    'Business': false,
    'Gym': false,
  };

  Map<String, bool> personalityTraits = {
    'Kind': false,
    'Ambitious': false,
    'Creative': false,
    'Outgoing': false,
    'Adventurous': false,
    'Humorous': false,
    'Spiritual': false,
    'Patient': false,
    'Organized': false,
    'Analytical': false,
    'Reserved': false,
    'Traditional': false,
  };

  int get selectedInterestCount =>
      interests.values.where((v) => v).length;

  int get selectedPersonalityCount =>
      personalityTraits.values.where((v) => v).length;

  void handleCheckboxChange(Map<String, bool> map, String key, bool? value,
      {int max = 5}) {
    final currentCount = map.values.where((v) => v).length;

    if (value == true && currentCount >= max) return;

    setState(() {
      map[key] = value!;
    });
  }

  bool isFormValid() {
    return selectedInterestCount > 0 && selectedInterestCount <= 5 &&
        selectedPersonalityCount > 0 && selectedPersonalityCount <= 5;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F4),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Interests & Personality',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Tell us about yourself to help find compatible matches.*',
              style: TextStyle(color: Colors.brown),
            ),
            const SizedBox(height: 20),

            const Text('Select your interests (choose up to 5)'),
            const SizedBox(height: 10),
            _buildCheckboxGrid(interests, (key, val) {
              handleCheckboxChange(interests, key, val);
            }),

            const SizedBox(height: 20),
            const Text('Select your personality traits (choose up to 5)'),
            const SizedBox(height: 10),
            _buildCheckboxGrid(personalityTraits, (key, val) {
              handleCheckboxChange(personalityTraits, key, val);
            }),

            const Spacer(),
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                onPressed: isFormValid()
                    ? () {
                        // ✅ Navigate to VoiceVideoIntroScreen
                        Navigator.pushNamed(context, '/voice-video-intro');
                      }
                    : null,
                style: ElevatedButton.styleFrom(
                  backgroundColor: isFormValid()
                      ? primaryColor
                      : primaryColor.withOpacity(0.5),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  'Next',
                  style: TextStyle(fontSize: 18, color: Colors.white),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildCheckboxGrid(
    Map<String, bool> data,
    Function(String, bool?) onChanged,
  ) {
    return Wrap(
      spacing: 10,
      runSpacing: -5,
      children: data.keys.map((key) {
        return SizedBox(
          width: 150,
          child: CheckboxListTile(
            contentPadding: EdgeInsets.zero,
            dense: true,
            controlAffinity: ListTileControlAffinity.leading,
            title: Text(key, style: const TextStyle(fontSize: 14)),
            value: data[key],
            onChanged: (val) => onChanged(key, val),
          ),
        );
      }).toList(),
    );
  }
}
