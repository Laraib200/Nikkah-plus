import 'package:flutter/material.dart';

class SignInDataScreen extends StatefulWidget {
  const SignInDataScreen({super.key});

  @override
  State<SignInDataScreen> createState() => _SignInDataScreenState();
}

class _SignInDataScreenState extends State<SignInDataScreen> {
  final Color primaryColor = const Color(0xFFB89C7D);
  bool rememberMe = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6F2),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 20),
            Center(
              child: Image.asset(
                'assets/images/splash.png', // Your logo here
                height: 70,
              ),
            ),
            const SizedBox(height: 20),
            const Center(
              child: Text(
                "Welcome Back",
                style: TextStyle(
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Email field with Icon
            TextField(
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.email_outlined),
                hintText: 'Email',
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Password field with Icon
            TextField(
              obscureText: true,
              decoration: InputDecoration(
                prefixIcon: const Icon(Icons.lock_outline),
                hintText: 'Password',
                filled: true,
                fillColor: Colors.white,
                contentPadding: const EdgeInsets.symmetric(vertical: 18),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 10),

            // Remember Me
            Row(
              children: [
                Checkbox(
                  value: rememberMe,
                  onChanged: (val) {
                    setState(() {
                      rememberMe = val!;
                    });
                  },
                ),
                const Text("Remember Me"),
              ],
            ),
            const SizedBox(height: 20),

            // Sign In Button
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton(
                onPressed: () => Navigator.pushNamed(context, '/home'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: primaryColor,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: const Text(
                  "Sign In",
                  style: TextStyle(color: Colors.white, fontSize: 16),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Social Text
            const Center(
              child: Text(
                "Or Sign In Using Your Socials",
                style: TextStyle(fontSize: 13),
              ),
            ),
            const SizedBox(height: 10),

            // Social Buttons Row
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                socialButton('assets/images/x.png'),
                const SizedBox(width: 20),
                socialButton('assets/images/fb.png'),
                const SizedBox(width: 20),
                socialButton('assets/images/apple.png'),
              ],
            ),
            const SizedBox(height: 30),

            // Bottom Text
            Center(
              child: RichText(
                text: TextSpan(
                  text: 'ALREADY HAVE AN ACCOUNT? ',
                  style: const TextStyle(color: Colors.black87),
                  children: [
                    TextSpan(
                      text: 'SIGN IN',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }

  Widget socialButton(String assetPath) {
    return Container(
      height: 44,
      width: 44,
      decoration: const BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        boxShadow: [BoxShadow(blurRadius: 3, color: Colors.grey)],
      ),
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Image.asset(assetPath),
      ),
    );
  }
}
