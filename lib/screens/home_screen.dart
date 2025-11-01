import 'package:flutter/material.dart';
import 'package:fuelfinder/screens/map_screen.dart'; // Tab 1
import 'package:fuelfinder/screens/profile_screen.dart'; 
// Kita tidak impor conversion_screen.dart lagi

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // ▼▼▼ BAGIAN INI BERUBAH ▼▼▼
  // Daftar halaman/widget yang akan ditampilkan sesuai tab
  static const List<Widget> _pages = <Widget>[
  MapScreen(),
  Center(
    child: Text('Halaman Statistik Pengeluaran BBM di Sini'),
  ),
  ProfileScreen(), // <-- INI YANG BARU
];
  // ▲▲▲ BAGIAN INI BERUBAH ▲▲▲

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Fuel Finder'),
      ),
      body: _pages.elementAt(_selectedIndex),
      
      // ▼▼▼ BAGIAN INI BERUBAH ▼▼▼
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.map),
            label: 'Peta SPBU', // Tab 1
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart), // Ikon berubah
            label: 'Statistik', // Label berubah
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Profil', // Tab 3
          ),
        ],
      // ▲▲▲ BAGIAN INI BERUBAH ▲▲▲
        currentIndex: _selectedIndex, 
        selectedItemColor: Colors.cyan, 
        onTap: _onItemTapped,
      ),
    );
  }
}