import 'package:geolocator/geolocator.dart';

class LocationService {
  
  /// Memeriksa izin dan mengambil posisi (Latitude & Longitude) saat ini.
  Future<Position> getCurrentLocation() async {
    bool serviceEnabled;
    LocationPermission permission;

    // 1. Cek apakah layanan lokasi (GPS) di HP menyala
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      // Jika tidak aktif, kirim error
      return Future.error('Layanan lokasi (GPS) Anda tidak aktif.');
    }

    // 2. Cek izin (permission)
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      // Jika izin ditolak, minta izin ke pengguna
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        return Future.error('Izin lokasi ditolak oleh pengguna.');
      }
    }
    
    if (permission == LocationPermission.deniedForever) {
      // Jika izin ditolak permanen, beri instruksi
      return Future.error(
        'Izin lokasi ditolak permanen. Harap aktifkan di pengaturan aplikasi.');
    } 

    // 3. Jika semua aman, ambil lokasi
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high // Meminta akurasi tinggi
    );
  }
}