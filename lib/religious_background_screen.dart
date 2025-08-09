import 'package:flutter/material.dart';

class ReligiousBackgroundScreen extends StatefulWidget {
  const ReligiousBackgroundScreen({Key? key}) : super(key: key);

  @override
  State<ReligiousBackgroundScreen> createState() =>
      _ReligiousBackgroundScreenState();
}

class _ReligiousBackgroundScreenState
    extends State<ReligiousBackgroundScreen> {
  final _formKey = GlobalKey<FormState>();

  String? religiosity;
  String? prayerLevel;
  String? madhab;
  String? location;

  final religiosityOptions = [
    'Very practicing',
    'Moderately practicing',
    'Somewhat practicing',
    'Not very practicing',
    'Cultural connection only',
  ];

  final prayerOptions = [
    'Five times daily',
    'Most prayers daily',
    'Friday prayers only',
    'Occasionally',
    'Rarely/Never',
  ];

  final Color themeColor = const Color(0xFFB89C7D);
  final Color dropdownFillColor = const Color(0xFFF5EFE9);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Religious Background'),
        backgroundColor: themeColor,
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 0,
      ),
      body: Form(
        key: _formKey,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 10),
                const Text(
                  'Tell us about your religious practices to help find compatible matches.*',
                  style: TextStyle(fontSize: 14, color: Colors.grey),
                ),
                const SizedBox(height: 20),
                _buildCustomDropdown(
                  label: 'How Religious Are You?*',
                  value: religiosity,
                  items: religiosityOptions,
                  onChanged: (val) => setState(() => religiosity = val),
                ),
                const SizedBox(height: 20),
                _buildCustomDropdown(
                  label: 'Prayer Level?*',
                  value: prayerLevel,
                  items: prayerOptions,
                  onChanged: (val) => setState(() => prayerLevel = val),
                ),
                const SizedBox(height: 20),
                TextFormField(
                  decoration: _inputDecoration('Madhab/School of thoughts'),
                  onChanged: (val) => madhab = val,
                ),
                const SizedBox(height: 20),
                TextFormField(
                  decoration: _inputDecoration('City, Country*'),
                  onChanged: (val) => location = val,
                  validator: (val) =>
                      val == null || val.isEmpty ? 'Please enter location' : null,
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          height: 55,
          child: ElevatedButton(
            onPressed: () {
              if (_formKey.currentState!.validate() &&
                  religiosity != null &&
                  prayerLevel != null) {
                Navigator.pushNamed(context, '/education-career');
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Please complete all required fields.')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: themeColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(30),
              ),
            ),
            child: const Text('Next', style: TextStyle(fontSize: 18, color: Colors.white)),
          ),
        ),
      ),
    );
  }

  Widget _buildCustomDropdown({
    required String label,
    required String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return DropdownButtonFormField<String>(
      isExpanded: true,
      decoration: _inputDecoration(label),
      value: value,
      icon: const Icon(Icons.keyboard_arrow_down),
      dropdownColor: Colors.white,
      items: items.map((option) {
        return DropdownMenuItem<String>(
          value: option,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(option),
              if (value == option)
                const Icon(Icons.check, color: Colors.green, size: 18),
            ],
          ),
        );
      }).toList(),
      onChanged: onChanged,
      validator: (val) => val == null ? 'Please select an option' : null,
    );
  }

  InputDecoration _inputDecoration(String label) {
    return InputDecoration(
      labelText: label,
      filled: true,
      fillColor: dropdownFillColor,
      labelStyle: TextStyle(color: Colors.brown[700]),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide(color: themeColor, width: 2),
      ),
    );
  }
}
