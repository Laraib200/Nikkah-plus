import 'package:flutter/material.dart';

class UpgradeScreen extends StatelessWidget {
  const UpgradeScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final Color brown = const Color(0xFFB89C7D);
    final Color teal = const Color(0xFF01796F);
    final Color lightGray = const Color(0xFFF2F2F2);

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Membership Plans',
                style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'Upgrade Your Journey to Love',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 4),
              const Text(
                'Choose the plan that best fits your needs and unlocks premium features to find your perfect match.',
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _periodChip('Monthly', teal),
                  _periodChip('Quarterly', Colors.grey),
                  _periodChip('Yearly', Colors.grey),
                ],
              ),
              const SizedBox(height: 20),
              _planCard('Free', '\$0', brown, teal, [
                'Create profile',
                'View compatible profiles',
                'Limited messaging',
                'Basic matching',
                'Profile search'
              ]),
              const SizedBox(height: 20),
              _planCard('Silver', '\$19.99', brown, teal, [
                'Ad-free experience',
                'Unlimited chat',
                'See who likes you',
                'Profile boost',
                'Advanced matching'
              ], highlight: true),
              const SizedBox(height: 20),
              _planCard('Gold', '\$39.99', brown, teal, [
                'All Silver features',
                'Access all profiles',
                'Priority support',
                'Profile badge',
                'Featured profile'
              ]),
              const SizedBox(height: 30),
              const Text(
                'Feature Comparison',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 12),
              _comparisonTable(brown, teal),
              const SizedBox(height: 20),
              Center(
                child: ElevatedButton(
                  onPressed: () {},
                  style: ElevatedButton.styleFrom(
                    backgroundColor: teal,
                    padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Upgrade to Gold',
                    style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Center(
                child: Text(
                  "You'll be charged \$39.99 monthly. Cancel anytime.",
                  style: TextStyle(fontSize: 12, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 80),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: brown,
        selectedItemColor: Colors.white,
        unselectedItemColor: Colors.white70,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.star), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: ''),
          BottomNavigationBarItem(icon: Icon(Icons.settings), label: ''),
        ],
      ),
    );
  }

  Widget _periodChip(String label, Color bgColor) {
    return Chip(
      label: Text(label, style: TextStyle(color: Colors.white)),
      backgroundColor: bgColor,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
    );
  }

  Widget _planCard(String title, String price, Color brown, Color teal, List<String> features, {bool highlight = false}) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: highlight ? teal : brown, width: 1.5),
        borderRadius: BorderRadius.circular(12),
        color: highlight ? teal.withOpacity(0.05) : Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (highlight)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                color: teal,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text('MOST POPULAR', style: TextStyle(color: Colors.white)),
            ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(price, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),
          ...features.map((e) => Row(
            children: [
              Icon(Icons.check, color: brown, size: 20),
              const SizedBox(width: 8),
              Expanded(child: Text(e, style: const TextStyle(fontSize: 14))),
            ],
          )).toList()
        ],
      ),
    );
  }

  Widget _comparisonTable(Color brown, Color teal) {
    final List<List<String>> rows = [
      ['Daily Likes', '10', 'Unlimited', 'Unlimited'],
      ['Profile Boost', 'X', '1/week', 'Unlimited'],
      ['Ad-Free', 'X', '✓', '✓'],
      ['Priority Support', 'X', 'X', '✓'],
      ['Matching', 'Basic', 'Tiered', 'Advanced'],
      ['View Who Likes You', 'X', '✓', '✓'],
    ];

    return Table(
      border: TableBorder.all(color: Colors.grey.shade300),
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(1),
        2: FlexColumnWidth(1),
        3: FlexColumnWidth(1),
      },
      children: [
        TableRow(
          decoration: BoxDecoration(color: Colors.grey.shade100),
          children: const [
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Feature', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Free', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Silver', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            Padding(
              padding: EdgeInsets.all(8),
              child: Text('Gold', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        for (var row in rows)
          TableRow(
            children: row.map((cell) => Padding(
              padding: const EdgeInsets.all(8),
              child: Center(
                child: Text(
                  cell,
                  style: TextStyle(
                    color: cell == '✓' ? teal : (cell == 'X' ? Colors.red : Colors.black),
                    fontWeight: cell == '✓' ? FontWeight.bold : FontWeight.normal,
                  ),
                ),
              ),
            )).toList(),
          ),
      ],
    );
  }
}
