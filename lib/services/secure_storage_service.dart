import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class SecureStorageService {
  
  // 1. Buat instance dari storage
  final _storage = const FlutterSecureStorage();

  // 2. Tentukan 'key' (kunci) untuk token Anda
  final String _tokenKey = 'auth_token';

  // FUNGSI UNTUK MENYIMPAN TOKEN (SESSION)
  Future<void> saveToken(String token) async {
    await _storage.write(key: _tokenKey, value: token);
    print('Token berhasil disimpan dengan aman');
  }

  // FUNGSI UNTUK MENGAMBIL TOKEN (SESSION)
  Future<String?> getToken() async {
    return await _storage.read(key: _tokenKey);
  }

  // FUNGSI UNTUK MENGHAPUS TOKEN (SAAT LOGOUT)
  Future<void> deleteToken() async {
    await _storage.delete(key: _tokenKey);
    print('Token berhasil dihapus (logout)');
  }
}