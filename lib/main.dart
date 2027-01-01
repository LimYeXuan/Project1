import 'package:flutter/material.dart';
import 'package:lab_1/components/block.dart';
import 'package:lab_1/components/mood_selector.dart';
import 'package:lab_1/palette.dart';
import 'package:lab_1/screen/settings.dart';

void main() {
  runApp(const MainPage());
}

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  ThemeMode _themeMode = ThemeMode.light;
  int _selectedIndex = 0;

  void _toggleTheme() {
    setState(() {
      if (_themeMode == ThemeMode.light) {
        _themeMode = ThemeMode.dark;
      } else {
        _themeMode = ThemeMode.light;
      }
    });
  }

  // keeping track of the index (function using setState)
  void _onNavigationTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  // private widget for the BottomNavigationBar
  BottomNavigationBar _bottomNavigationBar() {
    return BottomNavigationBar(
      currentIndex: _selectedIndex,
      onTap: _onNavigationTapped,
      items: const [
        BottomNavigationBarItem(icon: Icon(Icons.home), label: "home"),
        BottomNavigationBarItem(icon: Icon(Icons.star), label: "settings"),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: cream,
        appBarTheme: const AppBarTheme(
          backgroundColor: deepTeal,
          foregroundColor: cream,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: darkBg,
        appBarTheme: const AppBarTheme(
          backgroundColor: darkTeal,
          foregroundColor: cream,
        ),
      ),
      themeMode: _themeMode,
      home: _selectedIndex == 0
          ? HomePage(
              isDarkMode: _themeMode == ThemeMode.dark,
              onToggleTheme: _toggleTheme,
              someBar: _bottomNavigationBar(),
            )
          : SettingsScreen(bottomBar: _bottomNavigationBar()),
    );
  }
}

class HomePage extends StatelessWidget {
  final bool isDarkMode;
  final void Function() onToggleTheme;
  final Widget someBar;

  const HomePage({
    super.key,
    required this.isDarkMode,
    required this.onToggleTheme,
    required this.someBar,
  });

  void doSomething() {
    debugPrint('Larry has been notified.');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: doSomething,
          icon: const Icon(Icons.menu),
        ),
        title: const Text('Larry'),
        actions: [
          IconButton(
            icon: Icon(isDarkMode ? Icons.light_mode : Icons.dark_mode),
            onPressed: onToggleTheme,
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 24),
              const ProfileAvatar(),
              const SizedBox(height: 14),
              Text(
                'Larry',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 30,
                  color: isDarkMode ? cream : brown,
                ),
              ),
              const SizedBox(height: 8),
              const ProfileBadge(),
              const SizedBox(height: 40),
              const MoodSelector(),
              const SizedBox(height: 40),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Block(
                      icon: Icons.people,
                      value: '1.2K',
                      label: 'Followers',
                    ),
                    Block(
                      icon: Icons.person_add,
                      value: '3',
                      label: 'Following',
                    ),
                    Block(
                      icon: Icons.photo_library,
                      value: '48',
                      label: 'Posts',
                    ),
                    Block(
                      icon: Icons.favorite,
                      value: '9.9K',
                      label: 'Likes',
                      color: deepTeal,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
      bottomNavigationBar: someBar,
    );
  }
}

class ProfileAvatar extends StatelessWidget {
  const ProfileAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(5),
      decoration: const BoxDecoration(shape: BoxShape.circle, color: tan),
      child: ClipOval(
        child: Image.asset(
          larryImage,
          width: 200,
          height: 200,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class ProfileBadge extends StatelessWidget {
  const ProfileBadge({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
      decoration: BoxDecoration(
        color: brown,
        borderRadius: BorderRadius.circular(88.888),
      ),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.verified, size: 17, color: softTeal),
          SizedBox(width: 4),
          Text(
            'Just Larry',
            style: TextStyle(fontWeight: FontWeight.bold, color: cream),
          ),
        ],
      ),
    );
  }
}