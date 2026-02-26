import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'screens/chatbot_screen.dart';
import 'screens/nutrition_screen.dart';
import 'package:google_fonts/google_fonts.dart';
import 'screens/vision_lab_screen.dart';

void main() {
  runApp(const AIWellnessApp());
}

class AIWellnessApp extends StatelessWidget {
  const AIWellnessApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'AI Holistic Wellness Pro',
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: const Color(0xFF121212),
        primaryColor: const Color(0xFF3a7bd5),
        textTheme: GoogleFonts.outfitTextTheme(ThemeData.dark().textTheme),
        colorScheme: const ColorScheme.dark(
          primary: Color(0xFF3a7bd5),
          secondary: Color(0xFFda1b60),
        ),
      ),
      home: const MainNavigationScreen(),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const ChatbotScreen(),
    const VisionLabScreen(),
    const NutritionEngineScreen(),
    const WellnessCloudScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'AI Wellness Pro',
          style: GoogleFonts.outfit(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(icon: const Icon(Icons.person_outline), onPressed: () {}),
        ],
      ),
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: (index) =>
                setState(() => _selectedIndex = index),
            labelType: NavigationRailLabelType.none,
            backgroundColor: const Color(0xFF1e1e1e),
            selectedIconTheme: const IconThemeData(color: Color(0xFF00d2ff)),
            unselectedIconTheme: const IconThemeData(color: Colors.white54),
            destinations: const [
              NavigationRailDestination(
                icon: Icon(Icons.chat_bubble_outline),
                selectedIcon: Icon(Icons.chat_bubble),
                label: Text('AI Chat'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.remove_red_eye_outlined),
                selectedIcon: Icon(Icons.remove_red_eye),
                label: Text('AI Vision'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.restaurant_menu),
                selectedIcon: Icon(Icons.restaurant),
                label: Text('Nutrition'),
              ),
              NavigationRailDestination(
                icon: Icon(Icons.face_retouching_natural),
                selectedIcon: Icon(Icons.spa),
                label: Text('Wellness'),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1, color: Colors.white10),
          Expanded(child: _pages[_selectedIndex]),
        ],
      ),
    );
  }
}

class WellnessCloudScreen extends StatelessWidget {
  const WellnessCloudScreen({super.key});
  @override
  Widget build(BuildContext context) {
    return Center(
      child: FadeIn(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.cloud_done, size: 80, color: Colors.white24),
            const SizedBox(height: 20),
            const Text(
              'Skin & Hair Cloud Ecosystem',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              'Synchronizing your routine with AI data',
              style: TextStyle(color: Colors.white54),
            ),
          ],
        ),
      ),
    );
  }
}
