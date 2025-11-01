import 'package:flutter/material.dart';
import 'package:fuelfinder/screens/login_screen.dart';
import 'package:fuelfinder/services/secure_storage_service.dart';
import 'package:image_picker/image_picker.dart'; // Impor paket gambar

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final SecureStorageService _storageService = SecureStorageService();
  final ImagePicker _picker = ImagePicker();

  // TODO: Tambahkan variabel untuk menyimpan file gambar
  // File? _profileImage;

  // Fungsi untuk menangani LOGOUT
  Future<void> _handleLogout() async {
    // 1. Hapus token dari "brankas"
    await _storageService.deleteToken();

    // 2. Lempar pengguna kembali ke LoginScreen
    // Kita gunakan pushAndRemoveUntil agar pengguna tidak bisa "kembali" ke home
    if (mounted) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
        (route) => false, // Hapus semua rute sebelumnya
      );
    }
  }

  // Fungsi untuk memilih gambar (syarat tugas "ada gambar")
  Future<void> _pickImage() async {
    // TODO: Buka galeri untuk memilih gambar
    // final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    // if (image != null) {
    //   setState(() {
    //     _profileImage = File(image.path);
    //   });
    // }
    
    // Untuk saat ini, kita tampilkan pesan saja
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Logika Image Picker akan ada di sini')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Saya'),
        centerTitle: true,
        automaticallyImplyLeading: false, // Hilangkan tombol 'back'
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // 1. Tampilan Gambar Profil
            CircleAvatar(
              radius: 60,
              backgroundColor: Colors.grey[200],
              // TODO: Tampilkan _profileImage jika ada
              child: const Icon(Icons.person, size: 60, color: Colors.grey),
            ),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: _pickImage,
              icon: const Icon(Icons.camera_alt),
              label: const Text('Ubah Foto Profil'),
            ),
            
            const SizedBox(height: 30),
            const Divider(),
            const SizedBox(height: 30),
            
            // 2. Tombol Logout
            ElevatedButton.icon(
              onPressed: _handleLogout,
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red[700], // Warna merah
                foregroundColor: Colors.white, // Teks putih
                minimumSize: const Size(double.infinity, 50),
              ),
            ),
          ],
        ),
      ),
    );
  }
}