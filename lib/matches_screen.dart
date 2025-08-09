import 'package:flutter/material.dart';

class MatchesScreen extends StatefulWidget {
  const MatchesScreen({Key? key}) : super(key: key);

  @override
  State<MatchesScreen> createState() => _MatchesScreenState();
}

class _MatchesScreenState extends State<MatchesScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;

  bool isLikedWoman = false;
  bool isLikedMan = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _fadeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeIn));

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget buildProfileWithLike(
    String assetPath,
    double angle, {
    bool left = false,
    required bool isLiked,
    required VoidCallback onTap,
    required double imageWidth,
    required double imageHeight,
    required double heartSize,
  }) {
    return Column(
      children: [
        Transform.rotate(
          angle: angle,
          child: Container(
            margin: EdgeInsets.only(right: left ? 0 : imageWidth * 0.33, left: left ? imageWidth * 0.33 : 0),
            width: imageWidth,
            height: imageHeight,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  blurRadius: 10,
                  color: Colors.black26,
                  offset: const Offset(0, 5),
                )
              ],
              image: DecorationImage(
                fit: BoxFit.cover,
                image: AssetImage(assetPath),
              ),
            ),
          ),
        ),
        const SizedBox(height: 8),
        GestureDetector(
          onTap: onTap,
          child: Image.asset(
            isLiked
                ? 'assets/images/heart_filled.png'
                : 'assets/images/heart_outline.png',
            width: heartSize,
            height: heartSize,
          ),
        )
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    // Responsive sizes
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    final profileWidth = screenWidth * 0.3; // 30% of screen width
    final profileHeight = screenHeight * 0.25; // 25% of screen height
    final centerHeartSize = screenWidth * 0.1; // 10% of width
    final likeHeartSize = screenWidth * 0.07; // 7% of width

    return Scaffold(
      backgroundColor: Colors.white,
      body: SlideTransition(
        position: _slideAnimation,
        child: FadeTransition(
          opacity: _fadeAnimation,
          child: SafeArea(
            child: Padding(
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.06,
                vertical: screenHeight * 0.02,
              ),
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const Text(
                      'Discover Matches',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.015),
                    Container(
                      padding: EdgeInsets.all(screenWidth * 0.03),
                      decoration: BoxDecoration(
                        color: const Color(0xffe7f5e6),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Upgrade to Nika7 Gold',
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Color(0xff046c3a),
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  'See who likes you & unlock premium features',
                                  style: TextStyle(
                                    fontSize: 12,
                                    color: Color(0xff046c3a),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff046c3a),
                              foregroundColor: Colors.white,
                              padding: EdgeInsets.symmetric(
                                horizontal: screenWidth * 0.03,
                                vertical: screenHeight * 0.01,
                              ),
                            ),
                            onPressed: () {},
                            child: const Text("Upgrade"),
                          )
                        ],
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.05),
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            buildProfileWithLike(
                              'assets/images/woman.png',
                              -0.14,
                              left: true,
                              isLiked: isLikedWoman,
                              onTap: () {
                                setState(() {
                                  isLikedWoman = !isLikedWoman;
                                });
                              },
                              imageWidth: profileWidth,
                              imageHeight: profileHeight,
                              heartSize: likeHeartSize,
                            ),
                            buildProfileWithLike(
                              'assets/images/mohammad_ali.png',
                              0.14,
                              isLiked: isLikedMan,
                              onTap: () {
                                setState(() {
                                  isLikedMan = !isLikedMan;
                                });
                              },
                              imageWidth: profileWidth,
                              imageHeight: profileHeight,
                              heartSize: likeHeartSize,
                            ),
                          ],
                        ),
                        Positioned(
                          child: Image.asset(
                            'assets/images/heart_filled.png',
                            width: centerHeartSize,
                            height: centerHeartSize,
                          ),
                        )
                      ],
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    const Text(
                      "It's a match, Amina",
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xff694f3d),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.008),
                    const Text(
                      "Start a conversation now with each other",
                      style: TextStyle(color: Colors.grey),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: screenHeight * 0.04),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xffb8a48a),
                        foregroundColor: Colors.white,
                        shape: const StadiumBorder(),
                        padding: EdgeInsets.symmetric(
                          horizontal: screenWidth * 0.1,
                          vertical: screenHeight * 0.015,
                        ),
                      ),
                      onPressed: () {
                        // Navigation removed
                      },
                      child: const Text("Say Salaam"),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigation removed
                      },
                      child: const Text(
                        "Keep swiping",
                        style: TextStyle(color: Color(0xffa3907c)),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
