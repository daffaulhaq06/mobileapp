import 'package:flutter/material.dart';
import 'package:fuelfinder/screens/home_screen.dart';
import 'package:fuelfinder/screens/login_screen.dart';
import 'package:fuelfinder/services/secure_storage_service.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  // 1. Buat instance dari brankas kita
  final SecureStorageService _storageService = SecureStorageService();

  @override
  void initState() {
    super.initState();
    // 2. Panggil fungsi pengecekan saat layar ini pertama kali dibuka
    _checkLoginStatus();
  }

  Future<void> _checkLoginStatus() async {
    // 3. Beri jeda 2 detik agar splash screen terlihat
    await Future.delayed(const Duration(seconds: 2));

    // 4. Cek ke brankas apakah ada token
    String? token = await _storageService.getToken();

    // 5. Tentukan tujuan
    if (token != null) {
      // Jika ADA token, lempar ke Halaman Utama
      _navigateTo(const HomeScreen());
    } else {
      // Jika TIDAK ADA token, lempar ke Halaman Login
      _navigateTo(const LoginScreen());
    }
  }

  // 6. Fungsi navigasi yang aman
  void _navigateTo(Widget page) {
    // 'mounted' adalah pengecekan untuk memastikan widget masih ada di layar
    if (mounted) {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => page),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Ini adalah tampilan splash screen yang dilihat pengguna
    return const Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 20),
            Text('Memeriksa sesi...'),
          ],
        ),
      ),
    );
  }
}