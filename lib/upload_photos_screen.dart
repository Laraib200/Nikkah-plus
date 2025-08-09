import 'package:flutter/material.dart';
import 'religious_background_screen.dart'; // ✅ Make sure this is imported correctly

class UploadPhotosScreen extends StatefulWidget {
  const UploadPhotosScreen({Key? key}) : super(key: key);

  @override
  State<UploadPhotosScreen> createState() => _UploadPhotosScreenState();
}

class _UploadPhotosScreenState extends State<UploadPhotosScreen> {
  List<ImageProvider> uploadedImages = [];

  void _pickImage() {
    setState(() {
      if (uploadedImages.length < 9) {
        uploadedImages.add(const AssetImage('assets/placeholder.png'));
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    const Color bgColor = Color(0xFFFDF7F2);
    const Color borderColor = Color(0xFFD6CFC3);
    const Color accentColor = Color(0xFFB89C7D);

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: bgColor,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text(
          'Upload Photos',
          style: TextStyle(
            color: Colors.black87,
            fontWeight: FontWeight.bold,
            fontSize: 16,
          ),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Add photos to your profile. Your main photo will be visible to all users, while additional photos can be unlocked by matches.*",
              style: TextStyle(
                color: Colors.black54,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 20),

            // GridView for photos
            GridView.builder(
              shrinkWrap: true,
              itemCount: 9,
              physics: const NeverScrollableScrollPhysics(),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
              ),
              itemBuilder: (context, index) {
                if (index == 0 && uploadedImages.isEmpty) {
                  return GestureDetector(
                    onTap: _pickImage,
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(color: borderColor),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.camera_alt_outlined, color: Colors.black38),
                          SizedBox(height: 6),
                          Text("Add photo",
                              style: TextStyle(color: Colors.black45, fontSize: 12)),
                        ],
                      ),
                    ),
                  );
                } else if (index < uploadedImages.length) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image(
                      image: uploadedImages[index],
                      fit: BoxFit.cover,
                    ),
                  );
                } else {
                  return Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: borderColor),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: const Center(
                      child: Icon(Icons.add, color: Colors.black26),
                    ),
                  );
                }
              },
            ),

            const Spacer(),

            // ✅ Next Button (Always enabled here for demo)
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const ReligiousBackgroundScreen(),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: accentColor,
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
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
