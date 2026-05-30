import 'dart:async';
import 'package:flutter/material.dart';
import 'package:tdesign_flutter/tdesign_flutter.dart';
import 'package:amap_flutter_map/amap_flutter_map.dart';
import 'package:amap_flutter_location/amap_flutter_location.dart';
import 'package:amap_flutter_location/amap_location_option.dart';
import 'package:amap_flutter_base/amap_flutter_base.dart';

class LocationPickResult {
  final String address;
  final double latitude;
  final double longitude;

  LocationPickResult({
    required this.address,
    required this.latitude,
    required this.longitude,
  });
}

class LocationMarkPage extends StatefulWidget {
  const LocationMarkPage({super.key});

  @override
  State<LocationMarkPage> createState() => _LocationMarkPageState();
}

class _LocationMarkPageState extends State<LocationMarkPage> {
  AMapController? _mapController;
  AMapFlutterLocation? _locationPlugin;
  StreamSubscription<Map<String, Object>>? _locationListener;

  LatLng? _selectedLatLng;
  String _address = '';
  bool _isLocating = true;

  static const CameraPosition _kInitialPosition = CameraPosition(
    target: LatLng(39.909187, 116.397451),
    zoom: 15.0,
  );

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  void _initLocation() {
    AMapFlutterLocation.updatePrivacyShow(true, true);
    AMapFlutterLocation.updatePrivacyAgree(true);

    _locationPlugin = AMapFlutterLocation();

    _locationListener = _locationPlugin!.onLocationChanged().listen((
      Map<String, Object> result,
    ) {
      if (!mounted) return;
      final double? lat = result['latitude'] as double?;
      final double? lng = result['longitude'] as double?;
      final String? address = result['address'] as String?;
      final String? street = result['street'] as String?;
      final String? streetNumber = result['streetNumber'] as String?;
      final String? district = result['district'] as String?;
      final String? city = result['city'] as String?;
      final String? province = result['province'] as String?;

      if (lat != null && lng != null) {
        final latLng = LatLng(lat, lng);
        final formattedAddress =
            address ??
            [
              if (province != null && province.isNotEmpty) province,
              if (city != null && city.isNotEmpty) city,
              if (district != null && district.isNotEmpty) district,
              if (street != null && street.isNotEmpty) street,
              if (streetNumber != null && streetNumber.isNotEmpty) streetNumber,
            ].join('');

        setState(() {
          _selectedLatLng = latLng;
          _address = formattedAddress.isNotEmpty
              ? formattedAddress
              : '${lat.toStringAsFixed(6)}, ${lng.toStringAsFixed(6)}';
          _isLocating = false;
        });

        _mapController?.moveCamera(
          CameraUpdate.newCameraPosition(
            CameraPosition(target: latLng, zoom: 15.0),
          ),
        );
      }
    });

    final locationOption = AMapLocationOption();
    locationOption.onceLocation = true;
    locationOption.needAddress = true;
    locationOption.geoLanguage = GeoLanguage.DEFAULT;
    locationOption.locationMode = AMapLocationMode.Hight_Accuracy;
    locationOption.desiredAccuracy = DesiredAccuracy.Best;

    _locationPlugin!.setLocationOption(locationOption);
    _locationPlugin!.startLocation();
  }

  @override
  void dispose() {
    _locationListener?.cancel();
    _locationPlugin?.destroy();
    super.dispose();
  }

  void onMapCreated(AMapController controller) {
    _mapController = controller;
  }

  void onMapTap(LatLng latLng) {
    setState(() {
      _selectedLatLng = latLng;
      _address =
          '纬度: ${latLng.latitude.toStringAsFixed(6)}, 经度: ${latLng.longitude.toStringAsFixed(6)}';
    });
  }

  void _confirmLocation() {
    if (_selectedLatLng == null) return;
    Navigator.pop(
      context,
      LocationPickResult(
        address: _address,
        latitude: _selectedLatLng!.latitude,
        longitude: _selectedLatLng!.longitude,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final markerSet = _selectedLatLng != null
        ? <Marker>{
            Marker(
              position: _selectedLatLng!,
              icon: BitmapDescriptor.defaultMarker,
              infoWindow: InfoWindow(title: '所选位置', snippet: _address),
            ),
          }
        : <Marker>{};

    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: TDNavBar(
        title: '选择落水地点',
        centerTitle: true,
        useDefaultBack: true,
      ),
      body: Stack(
        children: [
          AMapWidget(
            initialCameraPosition: _selectedLatLng != null
                ? CameraPosition(target: _selectedLatLng!, zoom: 15.0)
                : _kInitialPosition,
            onMapCreated: onMapCreated,
            onTap: onMapTap,
            markers: markerSet,
            touchPoiEnabled: true,
            scaleEnabled: true,
            zoomGesturesEnabled: true,
            scrollGesturesEnabled: true,
          ),
          if (_isLocating)
            Center(
              child: Container(
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      '正在获取位置...',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          Positioned(
            top: 12,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: Center(
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(Icons.touch_app, size: 16, color: Colors.white),
                      SizedBox(width: 6),
                      Text(
                        '点击地图选择位置',
                        style: TextStyle(fontSize: 13, color: Colors.white),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Positioned(
            left: 16,
            right: 16,
            bottom: 32,
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withAlpha(25),
                    blurRadius: 10,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(
                        Icons.location_on,
                        color: const Color(0xFF2196F3),
                        size: 20,
                      ),
                      const SizedBox(width: 8),
                      const Text(
                        '已选位置',
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: Colors.black87,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    _address.isNotEmpty ? _address : '请在地图上点击选择位置',
                    style: TextStyle(
                      fontSize: 14,
                      color: _address.isNotEmpty
                          ? Colors.black87
                          : Colors.grey.shade500,
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 44,
                    child: TDButton(
                      text: '确认选择',
                      theme: TDButtonTheme.primary,
                      size: TDButtonSize.large,
                      shape: TDButtonShape.round,
                      disabled: _selectedLatLng == null,
                      onTap: _selectedLatLng != null ? _confirmLocation : null,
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
