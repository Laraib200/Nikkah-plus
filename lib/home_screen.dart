import 'package:flutter/material.dart';
import 'upgrade_screen.dart'; // Ensure this path is correct
import 'discover_matches_screen.dart'; // Add this import for routing

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Color primaryColor = const Color(0xFFB89C7D);
    final Color secondaryColor = const Color(0xFFF5EFE6);
    final Color tealGreen = const Color(0xFF01796F);

    return Scaffold(
      backgroundColor: secondaryColor,
      appBar: AppBar(
        backgroundColor: secondaryColor,
        elevation: 0,
        title: const Text(
          'Assalamu Alaikum, Amina',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Begin your journey to a blessed union',
                style: TextStyle(color: Colors.grey),
              ),
              const SizedBox(height: 16),
              const Text(
                'Featured Matches',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: 330,
                child: ListView(
                  scrollDirection: Axis.horizontal,
                  children: [
                    _buildMatchCard(context,
                        name: "Ahmed, 28",
                        profession: "Software Engineer",
                        matchPercent: "92%",
                        practicing: true,
                        familyOriented: true,
                        imageAsset: "assets/profile.png"),
                    _buildMatchCard(context,
                        name: "Fatima, 26",
                        profession: "Doctor",
                        matchPercent: "89%",
                        practicing: false,
                        familyOriented: true,
                        imageAsset: "assets/girl_profile.png"),
                  ],
                ),
              ),
              const SizedBox(height: 16),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const DiscoverMatchesScreen(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 60, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'View All',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 32),
              const Text(
                'Explore Features',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _buildFeatureIcon(Icons.question_answer, 'Ask the Mufti'),
                  _buildFeatureIcon(Icons.family_restroom, 'Family Panel'),
                  _buildFeatureIcon(Icons.calculate, 'Mahr Calculator'),
                  _buildFeatureIcon(Icons.visibility, 'Firasa Insights'),
                  _buildFeatureIcon(Icons.favorite, 'Emotional Journey'),
                  _buildFeatureIcon(Icons.flash_on, 'AI Companion'),
                  _buildFeatureIcon(Icons.map, 'Nikah Navigator'),
                ],
              ),
              const SizedBox(height: 24),
              const Text(
                'Your Journey',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.check_circle, color: Colors.teal),
                        SizedBox(width: 8),
                        Text('Your profile is 85% complete')
                      ],
                    ),
                    const SizedBox(height: 12),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: const [
                        Column(
                          children: [
                            Text('12'),
                            Text('Profile Views')
                          ],
                        ),
                        Column(
                          children: [
                            Text('5'),
                            Text('New Matches')
                          ],
                        ),
                        Column(
                          children: [
                            Text('3'),
                            Text('Conversations')
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 16),

              // Upgrade Section with Navigation
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                decoration: BoxDecoration(
                  color: Colors.teal,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Upgrade to Nika7 Gold see who likes you and unlock premium feature',
                        style: TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const UpgradeScreen(),
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                      ),
                      child: Text(
                        'Upgrade',
                        style: TextStyle(
                          color: tealGreen,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        selectedItemColor: primaryColor,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Chat'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.mail), label: 'Inbox'),
        ],
      ),
    );
  }

  Widget _buildMatchCard(BuildContext context,
      {required String name,
      required String profession,
      required String matchPercent,
      required bool practicing,
      required bool familyOriented,
      required String imageAsset}) {
    return Container(
      width: 220,
      margin: const EdgeInsets.only(right: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.shade200,
            blurRadius: 6,
            offset: const Offset(0, 4),
          )
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: AssetImage(imageAsset),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      "Online",
                      style: TextStyle(color: Colors.green),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 4),
                      decoration: BoxDecoration(
                        color: Colors.teal,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        matchPercent,
                        style: const TextStyle(color: Colors.white),
                      ),
                    )
                  ],
                ),
                const SizedBox(height: 4),
                Text(name,
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                Text(profession),
                const SizedBox(height: 4),
                if (practicing)
                  const Text("Practicing",
                      style: TextStyle(color: Colors.teal)),
                if (familyOriented)
                  const Text("Family oriented",
                      style: TextStyle(color: Colors.teal)),
                const SizedBox(height: 8),
                ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF01796F),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(20),
                    ),
                  ),
                  child: const Text(
                    'View Profile',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  Widget _buildFeatureIcon(IconData icon, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Icon(icon, color: Colors.brown),
        ),
        const SizedBox(height: 4),
        Text(label, textAlign: TextAlign.center)
      ],
    );
  }
}
