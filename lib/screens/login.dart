import 'package:flutter/material.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String? _selectedRole;
  String _statusMessage = "";
  Color _statusColor = Colors.red;

  final List<String> _roles = ["User", "Admin", "Collaborator"];

  void _handleLogin() {
    String u = _usernameController.text.trim();
    String p = _passwordController.text.trim();

    if (u.isEmpty || p.isEmpty || _selectedRole == null) {
      setState(() {
        _statusMessage = "⚠️ Please fill all fields.";
        _statusColor = Colors.red;
      });
      return;
    }

    bool isValid = false;
    String targetRoute = '/dashboard';

    if (_selectedRole == "User" && u == "user" && p == "1234") {
      isValid = true;
      targetRoute = '/dashboard';
    } else if (_selectedRole == "Admin" && u == "admin" && p == "1234") {
      isValid = true;
      targetRoute = '/admin';
    } else if (_selectedRole == "Collaborator" &&
        u == "partner" &&
        p == "1234") {
      isValid = true;
      targetRoute = '/collaborator';
    }

    if (isValid) {
      setState(() {
        _statusMessage = "✅ Login successful!";
        _statusColor = Colors.green;
      });

      Future.delayed(const Duration(milliseconds: 500), () {
        if (mounted) {
          Navigator.pushReplacementNamed(context, targetRoute);
        }
      });
    } else {
      setState(() {
        _statusMessage = "❌ Invalid credentials.";
        _statusColor = Colors.red;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    // Check if the screen is wide (Desktop/Tablet) or narrow (Mobile)
    final bool isMobile = MediaQuery.of(context).size.width < 800;

    return Scaffold(
      body: Stack(
        children: [
          // 1. Background Image
          Positioned.fill(
            child: Opacity(
              opacity: 0.85,
              child: Image.asset('assets/images/mapbg.jpg', fit: BoxFit.cover),
            ),
          ),

          // 2. Responsive Content
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Flex(
                direction: isMobile ? Axis.vertical : Axis.horizontal,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // --- LOGIN FORM ---
                  Container(
                    width: isMobile ? double.infinity : 380,
                    constraints: const BoxConstraints(maxWidth: 400),
                    padding: const EdgeInsets.all(30),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [Color(0xFFEDE6D1), Color(0xFFC5D6B8)],
                      ),
                      borderRadius: BorderRadius.circular(16),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 20,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Text(
                          "Welcome to ByaNaga",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF3B4A2F),
                          ),
                        ),
                        const Text(
                          "Your smart tourism companion",
                          style: TextStyle(
                            fontSize: 14,
                            color: Color(0xFF5E5A43),
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextField(
                          controller: _usernameController,
                          decoration: const InputDecoration(
                            hintText: "Username",
                            filled: true,
                            fillColor: Colors.white70,
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        TextField(
                          controller: _passwordController,
                          obscureText: true,
                          decoration: const InputDecoration(
                            hintText: "Password",
                            filled: true,
                            fillColor: Colors.white70,
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 12),
                        DropdownButtonFormField<String>(
                          value: _selectedRole,
                          hint: const Text("Login as..."),
                          items: _roles
                              .map(
                                (r) =>
                                    DropdownMenuItem(value: r, child: Text(r)),
                              )
                              .toList(),
                          onChanged: (val) =>
                              setState(() => _selectedRole = val),
                          decoration: const InputDecoration(
                            fillColor: Colors.white70,
                            filled: true,
                            border: OutlineInputBorder(),
                          ),
                        ),
                        const SizedBox(height: 20),
                        ElevatedButton(
                          onPressed: _handleLogin,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF6B5E3D),
                            minimumSize: const Size(double.infinity, 50),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: const Text(
                            "Login",
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          _statusMessage,
                          style: TextStyle(
                            color: _statusColor,
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const Divider(height: 30),
                        Wrap(
                          alignment: WrapAlignment.center,
                          crossAxisAlignment: WrapCrossAlignment.center,
                          children: [
                            const Text("Don't have an account?"),
                            TextButton(
                              onPressed: () =>
                                  Navigator.pushNamed(context, '/register'),
                              child: const Text(
                                "Join ByaNaga",
                                style: TextStyle(
                                  color: Color(0xFF3B4A2F),
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),

                  // Spacer for Desktop
                  if (!isMobile) const SizedBox(width: 80),

                  // --- LOGO (Hidden or Stacked on Mobile) ---
                  if (!isMobile)
                    Opacity(
                      opacity: 0.85,
                      child: Image.asset(
                        'assets/images/bynaga.png',
                        width: 400,
                        fit: BoxFit.contain,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
