import 'package:flutter/material.dart';

class SignInScreen extends StatelessWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image
          SizedBox.expand(
            child: Image.asset(
              'assets/images/couple.png',
              fit: BoxFit.cover,
            ),
          ),

          // Overlay Content
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 40),

              // Back Button
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: GestureDetector(
                  onTap: () {
                    Navigator.pop(context);
                  },
                  child: Image.asset(
                    'assets/images/back.png',
                    width: 30,
                    height: 30,
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // Logo
              Center(
                child: Image.asset(
                  'assets/images/logo2.png',
                  width: 60,
                  height: 60,
                ),
              ),

              const Spacer(),

              // Bottom Section
              Padding(
                padding: const EdgeInsets.only(bottom: 40.0),
                child: Column(
                  children: [
                    // Sign In Button
                    Center(
                      child: SizedBox(
                        width: 250,
                        height: 50,
                        child: OutlinedButton(
                          onPressed: () {
                            // ✅ Navigate to SignInDataScreen
                            Navigator.pushNamed(context, '/signin-data');
                          },
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(color: Color(0xFFB89C7D)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),
                          child: const Text(
                            'Sign in',
                            style: TextStyle(
                              fontSize: 16,
                              color: Color(0xFFB89C7D),
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // Sign Up Prompt
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          // ✅ Fixed the route from '/signup' to '/sign-up'
                          Navigator.pushNamed(context, '/sign-up');
                        },
                        child: const Text.rich(
                          TextSpan(
                            text: "Don't have an account? ",
                            style: TextStyle(color: Colors.black87),
                            children: [
                              TextSpan(
                                text: "SIGN UP",
                                style: TextStyle(
                                  color: Color(0xFF47B4A4),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
