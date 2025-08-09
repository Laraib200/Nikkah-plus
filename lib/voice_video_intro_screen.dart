import 'package:flutter/material.dart';

class VoiceVideoIntroScreen extends StatefulWidget {
  const VoiceVideoIntroScreen({super.key});

  @override
  State<VoiceVideoIntroScreen> createState() => _VoiceVideoIntroScreenState();
}

class _VoiceVideoIntroScreenState extends State<VoiceVideoIntroScreen> {
  String? selectedPrompt;
  final List<String> prompts = [
    "Tell us about yourself",
    "What are you looking for?",
    "What's something unique about you?"
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFDF9F4),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFDF9F4),
        elevation: 0,
        leading: const BackButton(color: Colors.black),
        title: const Text(
          'Voice & Video Introduction',
          style: TextStyle(color: Colors.black, fontWeight: FontWeight.bold),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Add a personal touch to your profile with a voice or video introduction. This helps build trust and emotional connection.",
              style: TextStyle(fontSize: 14, color: Colors.black87),
            ),
            const SizedBox(height: 6),
            const Row(
              children: [
                Spacer(),
                Chip(
                  backgroundColor: Color(0xFFD7F2E3),
                  label: Text(
                    'Optional',
                    style: TextStyle(color: Colors.green, fontSize: 12),
                  ),
                )
              ],
            ),
            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF6EDE6),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Voice Introduction",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    "A 30 Second Voice introduction helps potential matches connect with your personality.",
                    style: TextStyle(fontSize: 13, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    value: selectedPrompt,
                    hint: const Text("Select a prompt"),
                    items: prompts.map((prompt) {
                      return DropdownMenuItem(
                        value: prompt,
                        child: Text(prompt),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        selectedPrompt = value;
                      });
                    },
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 12, vertical: 14),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(color: Colors.grey),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton.icon(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFB89C7D),
                      padding: const EdgeInsets.symmetric(
                          vertical: 14, horizontal: 20),
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () {
                      // TODO: Implement recording logic
                    },
                    icon: const Icon(Icons.mic, color: Colors.white),
                    label: const Text(
                      "Record Voice Intro",
                      style: TextStyle(color: Colors.white),
                    ),
                  )
                ],
              ),
            ),
            const Spacer(),
            Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      side: const BorderSide(color: Color(0xFFB89C7D)),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      // TODO: Implement skip
                    },
                    child: const Text(
                      "Skip",
                      style: TextStyle(color: Color(0xFFB89C7D)),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFDED3C3),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      // TODO: Go to next step
                    },
                    child: const Text(
                      "Next",
                      style: TextStyle(color: Colors.white),
                    ),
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
