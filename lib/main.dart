import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Ensure these filenames match exactly with your /lib/screens/ folder
import 'screens/login.dart';
import 'screens/register.dart';
import 'screens/dashboard.dart';
import 'screens/admin_dashboard.dart';
import 'screens/collaborator_dashboard.dart';

void main() async {
  // Required for async main and SharedPreferences
  WidgetsFlutterBinding.ensureInitialized();

  // Check for existing session
  final prefs = await SharedPreferences.getInstance();
  final String? token = prefs.getString('token');
  final String? role = prefs.getString('role');

  // Determine starting page based on login status and role
  String initialRoute = '/login';

  if (token != null && token.isNotEmpty) {
    if (role == 'Admin') {
      initialRoute = '/admin';
    } else if (role == 'Collaborator') {
      initialRoute = '/collaborator';
    } else {
      initialRoute = '/dashboard';
    }
  }

  runApp(ByNagaApp(initialRoute: initialRoute));
}

class ByNagaApp extends StatelessWidget {
  final String initialRoute;
  const ByNagaApp({super.key, required this.initialRoute});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'ByaNaga Tourism System',

      // Updated theme to perfectly match your ByaNaga Earth Tone palette
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF6B5E3D), // Primary Brown
          primary: const Color(0xFF6B5E3D),
          secondary: const Color(0xFFC5D6B8), // Sage Green
          surface: const Color(0xFFF2EFEA), // Cream/Off-white
        ),
        scaffoldBackgroundColor: const Color(0xFFF2EFEA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF6B5E3D),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            color: Color(0xFF3B4A2F), // Dark Forest Green
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      initialRoute: initialRoute,
      routes: {
        '/login': (context) => const LoginPage(),
        '/register': (context) => const RegisterPage(),
        '/dashboard': (context) => const ByNagaDashboard(),
        '/admin': (context) => const AdminDashboard(),
        '/collaborator': (context) => const CollaboratorDashboard(),
      },
    );
  }
}
