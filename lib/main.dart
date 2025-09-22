import 'package:flutter/material.dart';
import 'screens/splash_screen.dart';
import 'screens/login_page.dart';
import 'screens/register_page.dart';
import 'screens/home_page.dart';
import 'screens/profile_page.dart';
import 'screens/code_info_page.dart';
import 'screens/notes_page.dart';
import 'screens/flashcard_page.dart';
import 'screens/quiz_page.dart';
import 'screens/progress_page.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const StudyBuddyApp());
}

class StudyBuddyApp extends StatelessWidget {
  const StudyBuddyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'StudyBuddy',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: Colors.deepPurple, useMaterial3: true),
      initialRoute: SplashScreen.routeName,
      routes: {
        SplashScreen.routeName: (_) => const SplashScreen(),
        LoginPage.routeName: (_) => const LoginPage(),
        RegisterPage.routeName: (_) => const RegisterPage(),
        HomePage.routeName: (_) => const HomePage(),
        ProfilePage.routeName: (_) => const ProfilePage(),
        CodeInfoPage.routeName: (_) => const CodeInfoPage(),
        NotesPage.routeName: (_) => const NotesPage(),
        FlashcardPage.routeName: (_) => const FlashcardPage(),
        QuizPage.routeName: (_) => const QuizPage(),
        ProgressPage.routeName: (_) => const ProgressPage(),
      },
    );
  }
}
