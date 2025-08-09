import 'package:flutter/material.dart';

// 📄 Screens
import 'splash_screen.dart';
import 'get_started_screen.dart';
import 'create_account.dart';
import 'signin_screen.dart';
import 'signin_data.dart';
import 'sign_up_screen.dart';
import 'welcome_screen.dart';
import 'profile_screen.dart';
import 'about_yourself_screen.dart';
import 'birthday_screen.dart';
import 'religious_background_screen.dart';
import 'education_career_screen.dart';
import 'marriage_family_screen.dart';
import 'interests_personality_screen.dart';
import 'voice_video_intro_screen.dart';
import 'home_screen.dart';
import 'discover_matches_screen.dart';
import 'matches2_screen.dart';

// 🔹 Ambiguous import fix — give alias to one of them
import 'matches_screen.dart' as matches_screen;
import 'family_panel.dart' as family_panel;

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Nikah Plus',
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/welcome': (context) => const WelcomeScreen(),
        '/get-started': (context) => const GetStartedScreen(),
        '/create-account': (context) => const CreateAccountScreen(),
        '/sign-in': (context) => const SignInScreen(),
        '/signin-data': (context) => const SignInDataScreen(),
        '/sign-up': (context) => const SignUpScreen(),
        '/profile': (context) => const ProfileScreen(),
        '/about-yourself': (context) => const AboutYourselfScreen(),
        '/birthday': (context) => const BirthdayScreen(),
        '/religious-background': (context) => const ReligiousBackgroundScreen(),
        '/education-career': (context) => const EducationCareerScreen(),
        '/marriage-family': (context) => const MarriageFamilyScreen(),
        '/interests-personality': (context) => const InterestsPersonalityScreen(),
        '/voice-video-intro': (context) => const VoiceVideoIntroScreen(),
        '/home': (context) => const HomeScreen(),
        '/discover-matches': (context) => const DiscoverMatchesScreen(),
        '/matches2': (context) => const Matches2Screen(),

        // 🔹 Now specifying exactly which MatchesScreen to use
        '/matches_screen': (context) => matches_screen.MatchesScreen(),
        '/family_panel': (context) => const family_panel.FamilyPanelScreen(),
      },
    );
  }
}
