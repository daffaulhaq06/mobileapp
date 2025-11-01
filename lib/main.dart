import 'package:flutter/material.dart';
import 'package:fuelfinder/screens/splash_screen.dart'; // Impor splash screen kita

// 1. Impor paket yang dibutuhkan untuk notifikasi
import 'package:timezone/data/latest.dart' as tz;
import 'package:timezone/timezone.dart' as tz;

Future<void> main() async { // 2. Ubah main menjadi 'async'
  
  // 3. Pastikan Flutter siap
  WidgetsFlutterBinding.ensureInitialized();
  
  // 4. Inisialisasi Timezone (INI KEMUNGKINAN BESAR PENYEBAB CRASH)
  tz.initializeTimeZones();
  
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fuel Finder',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.cyan),
        useMaterial3: true,
      ),
      debugShowCheckedModeBanner: false, 
      home: const SplashScreen(), 
    );
  }
}