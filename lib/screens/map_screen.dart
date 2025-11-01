import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:fuelfinder/services/location_service.dart';
import 'package:geolocator/geolocator.dart';
// ▼▼▼ IMPOR API SERVICE KITA ▼▼▼
import 'package:fuelfinder/services/api_service.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({super.key});

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  // Service
  final LocationService _locationService = LocationService();
  final ApiService _apiService = ApiService(); // <-- Tambahkan ini
  final Completer<GoogleMapController> _mapController = Completer();

  // Status
  bool _isLoading = true;
  String? _errorMessage;
  Position? _currentPosition;

  // ▼▼▼ DAFTAR PIN (MARKERS) ▼▼▼
  final Set<Marker> _markers = {};

  static const CameraPosition _defaultLocation = CameraPosition(
    target: LatLng(-6.2088, 106.8456),
    zoom: 14,
  );

  @override
  void initState() {
    super.initState();
    _determinePositionAndFindSpbu();
  }

  // Ganti nama fungsi ini agar lebih jelas
  Future<void> _determinePositionAndFindSpbu() async {
    setState(() {
      _isLoading = true;
      _errorMessage = null;
    });

    try {
      // 1. Dapatkan Lokasi Pengguna
      final position = await _locationService.getCurrentLocation();
      setState(() {
        _currentPosition = position;
      });

      // Pindahkan kamera ke lokasi pengguna
      _animateCameraToPosition(position);

      // 2. Dapatkan SPBU Terdekat (FITUR BARU)
      await _findNearbySpbu(position);
      
    } catch (e) {
      setState(() {
        _errorMessage = e.toString();
      });
    } finally {
      setState(() {
        _isLoading = false;
      });
    }
  }

  // ▼▼▼ FUNGSI BARU UNTUK MENCARI SPBU ▼▼▼
  Future<void> _findNearbySpbu(Position position) async {
    try {
      // Panggil "telepon" kita ke Google Maps
      final results = await _apiService.findNearbySpbu(
        position.latitude,
        position.longitude,
      );

      // Bersihkan marker lama
      _markers.clear();

      // Loop setiap hasil SPBU dan buat marker
      for (var place in results) {
        final lat = place['geometry']['location']['lat'];
        final lng = place['geometry']['location']['lng'];
        final name = place['name'];
        final placeId = place['place_id']; // Penting untuk nanti

        final marker = Marker(
          markerId: MarkerId(placeId),
          position: LatLng(lat, lng),
          infoWindow: InfoWindow(
            title: name,
            snippet: 'Klik untuk detail', // Teks saat pin di-tap
          ),
          onTap: () {
            // TODO: (Tahap Depan) Pindah ke Halaman Detail SPBU
            print('Mengetuk pin: $name ($placeId)');
          },
        );
        _markers.add(marker);
      }
      
      // Update UI dengan marker baru
      setState(() {});

    } catch (e) {
      // Tangani jika API Google Maps error
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error API SPBU: $e')),
      );
    }
  }
  // ▲▲▲ -------------------------- ▲▲▲

  Future<void> _animateCameraToPosition(Position position) async {
    final GoogleMapController controller = await _mapController.future;
    controller.animateCamera(CameraUpdate.newCameraPosition(
      CameraPosition(
        target: LatLng(position.latitude, position.longitude),
        zoom: 15.0,
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _buildBody(),
      // Tambahkan tombol 'Refresh'
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _determinePositionAndFindSpbu,
        label: const Text('Cari SPBU di Sini'),
        icon: const Icon(Icons.refresh),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }

  Widget _buildBody() {
    // Tampilan Error dan Loading masih sama
    if (_isLoading && _currentPosition == null) {
      return const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularProgressIndicator(),
            SizedBox(height: 16),
            Text('Mencari lokasi Anda...'),
          ],
        ),
      );
    }

    if (_errorMessage != null) {
      // ... (kode error masih sama) ...
    }

    // Tampilan Peta (sekarang dengan markers)
    return GoogleMap(
      mapType: MapType.normal,
      initialCameraPosition: _currentPosition != null
          ? CameraPosition(
              target: LatLng(
                _currentPosition!.latitude,
                _currentPosition!.longitude,
              ),
              zoom: 15.0,
            )
          : _defaultLocation,
      onMapCreated: (GoogleMapController controller) {
        _mapController.complete(controller);
      },
      myLocationEnabled: true,
      myLocationButtonEnabled: true,
      // ▼▼▼ TAMPILKAN MARKERS KITA ▼▼▼
      markers: _markers, 
    );
  }
}