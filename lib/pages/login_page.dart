import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  late TextEditingController emailController;
  late TextEditingController passwordController;

  Future<void> loginApi() async {
    final response = await http.post(
      Uri.parse('https://admin4e06.vps-poliban.my.id/api/akademik/login'),
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode({
        'email': emailController.text,
        'password': passwordController.text,
      }),
    );

    if (!mounted) return;

    debugPrint('status: ${response.statusCode}');
    debugPrint('body: ${response.body}');

    if (response.statusCode == 200) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const DashboardPage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text("Login gagal")));
    }
  }

  @override
  void initState() {
    super.initState();
    emailController = TextEditingController();
    passwordController = TextEditingController();
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Banner foto kampus
            Image.asset(
              "lib/assets/gedungpoliban.jpeg",
              fit: BoxFit.cover,
              width: double.infinity,
              height: 180,
            ),

            const SizedBox(height: 16),

            // Logo kampus
            CircleAvatar(
              backgroundImage: const AssetImage("lib/assets/logopoliban.png"),
              radius: 40,
            ),

            const SizedBox(height: 16),

            // Judul
            const Text(
              "Masuk dan Verifikasi",
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 20, 90, 147),
              ),
            ),

            const SizedBox(height: 8),
            const Text(
              "Login sebagai admin keuangan untuk menggunakan sistem",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14, color: Colors.black54),
            ),

            const SizedBox(height: 24),

            // Form login
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  TextFormField(
                    controller: emailController,
                    decoration: const InputDecoration(
                      labelText: "Email / akun pengguna",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: passwordController,
                    obscureText: true,
                    decoration: const InputDecoration(
                      labelText: "Password *",
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () {
                        // aksi lupa password
                      },
                      child: const Text("Lupa Kata Sandi?"),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color.fromARGB(255, 20, 90, 147),
                      ),
                      onPressed: () async {
                        await loginApi();
                      },
                      child: const Text(
                        "Masuk",
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 120),

            // Footer
            const Text(
              "2025 SIMPADU Politeknik Negeri Banjarmasin",
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
