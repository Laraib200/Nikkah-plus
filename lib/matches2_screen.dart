import 'package:flutter/material.dart';
import 'package:swipe_cards/swipe_cards.dart';


class Matches2Screen extends StatefulWidget {
  const Matches2Screen({super.key});

  @override
  State<Matches2Screen> createState() => _Matches2ScreenState();
}

class _Matches2ScreenState extends State<Matches2Screen> {
  late MatchEngine _matchEngine;
  final List<SwipeItem> _swipeItems = [];

  final List<Map<String, String>> profiles = [
    {
      "name": "Muhammad Ali, 25",
      "location": "Lahore, Pakistan",
      "image": "assets/images/mohammad_ali.png",
    },
    {
      "name": "Abdul Bakr, 23",
      "location": "Karachi, Pakistan",
      "image": "assets/images/man.png",
    },
    {
      "name": "Zara, 27",
      "location": "Islamabad, Pakistan",
      "image": "assets/images/girl.png",
    },
  ];

  final Color themeColor = const Color(0xFFBFA278);

  @override
  void initState() {
    super.initState();

    for (var profile in profiles) {
      _swipeItems.add(
        SwipeItem(
          content: profile,
          likeAction: () {
            print("Liked ${profile["name"]}");
            Navigator.pushNamed(context, '/matches_screen'); // ✅ Corrected route
          },
          nopeAction: () {
            print("Disliked ${profile["name"]}");
          },
          superlikeAction: () {
            print("Superliked ${profile["name"]}");
          },
        ),
      );
    }

    _matchEngine = MatchEngine(swipeItems: _swipeItems);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: themeColor,
        title: const Text(
          "Matches",
          style: TextStyle(color: Colors.white),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Expanded(
            child: SwipeCards(
              matchEngine: _matchEngine,
              itemBuilder: (BuildContext context, int index) {
                final profile =
                    _swipeItems[index].content as Map<String, String>;

                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 6,
                  child: Stack(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: Image.asset(
                          profile["image"]!,
                          fit: BoxFit.cover,
                          width: double.infinity,
                          height: double.infinity,
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: themeColor.withOpacity(0.85),
                            borderRadius: const BorderRadius.vertical(
                              bottom: Radius.circular(16),
                            ),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Text(
                                profile["name"]!,
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                profile["location"]!,
                                style: const TextStyle(
                                  color: Colors.white70,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
              onStackFinished: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("No more profiles")),
                );
              },
              itemChanged: (SwipeItem item, int index) {},
            ),
          ),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // ❌ Dislike
              CircleAvatar(
                radius: 30,
                backgroundColor: themeColor.withOpacity(0.2),
                child: IconButton(
                  icon: const Icon(Icons.clear, color: Colors.red),
                  onPressed: () {
                    _matchEngine.currentItem?.nope();
                  },
                ),
              ),
              // ❤️ Like
              CircleAvatar(
                radius: 30,
                backgroundColor: themeColor.withOpacity(0.2),
                child: IconButton(
                  icon: const Icon(Icons.favorite, color: Colors.green),
                  onPressed: () {
                    _matchEngine.currentItem?.like();
                  },
                ),
              ),
            ],
          ),
          const SizedBox(height: 32),
        ],
      ),
    );
  }
}
