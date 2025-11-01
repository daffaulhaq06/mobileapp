import 'package:http/http.dart' as http;
import 'dart:convert'; // Untuk jsonEncode dan jsonDecode

class ApiService {
  
  // ==========================================================
  // 1. KONEKSI KE BACKEND (PHP) ANDA
  // ==========================================================

  // Ganti URL ini dengan URL backend (XAMPP) Anda.
  // Gunakan '10.0.2.2' jika tes di Emulator Android.
  final String _myBackendBaseUrl = 'http://10.0.2.2/api_fuelfinder'; 

  /// Fungsi untuk login ke backend Anda
  Future<String> login(String username, String password) async {
    // Tentukan endpoint-nya, misal /login.php
    final url = Uri.parse('$_myBackendBaseUrl/login.php');
    
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json; charset=UTF-8'},
        body: jsonEncode({
          'username': username,
          'password': password,
        }),
      );

      final data = jsonDecode(response.body);

      if (response.statusCode == 200 && data['status'] == 'success') {
        // Asumsi backend mengembalikan 'token' jika sukses
        return data['token']; 
      } else {
        // Asumsi backend memberi 'message' jika gagal
        throw Exception('Gagal Login: ${data['message']}');
      }
    } catch (e) {
      // Error jaringan atau server XAMPP tidak menyala
      throw Exception('Gagal terhubung ke server. Cek koneksi/XAMPP Anda.');
    }
  }

  // TODO: Tambah fungsi register(), submitRating(), dll di sini.

  // ==========================================================
  // 2. KONEKSI KE API GOOGLE MAPS
  // ==========================================================

  final String _googleMapsBaseUrl = 'https://maps.googleapis.com/maps/api/place';
  
  // Kunci API Google Maps Anda
  // (Harus sama dengan yang Anda masukkan di AndroidManifest.xml)
  final String _googleApiKey = 'AIzaSyDghrlbWpukQGdJaOSoW-IrmelCud360ck'; // (Kunci API Anda yang asli)

  /// Fungsi untuk mencari SPBU terdekat via Google Maps API
  /// Mengembalikan daftar data SPBU
  Future<List<dynamic>> findNearbySpbu(double latitude, double longitude) async {
    final String radius = '5000'; // Radius 5000 meter (5 km)
    final String type = 'gas_station'; // Tipe lokasi: SPBU
    
    final url = Uri.parse(
      '$_googleMapsBaseUrl/nearbysearch/json'
      '?location=$latitude,$longitude'
      '&radius=$radius'
      '&type=$type'
      '&key=$_googleApiKey'
    );

    try {
      final response = await http.get(url);
      final data = jsonDecode(response.body);

      if (data['status'] == 'OK') {
        // Mengembalikan list/array 'results' dari JSON
        return data['results'] as List<dynamic>; 
      } else if (data['status'] == 'ZERO_RESULTS') {
        return []; // Tidak ada SPBU terdekat
      } else {
        // Error dari Google (misal: API key salah, tagihan belum dibayar, dll)
        throw Exception('Gagal mencari SPBU: ${data['error_message']}');
      }
    } catch (e) {
      throw Exception('Gagal terhubung ke Google Maps. Cek koneksi Anda.');
    }
  }
}