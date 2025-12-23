
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:geolocator/geolocator.dart';

class GpsTrackerScreen extends StatefulWidget {
  @override
  _GpsTrackerScreenState createState() => _GpsTrackerScreenState();
}

class _GpsTrackerScreenState extends State<GpsTrackerScreen> {
  // Current position
  LatLng? _currentPosition;
  // Path history
  final List<LatLng> _route = [];
  // Distance
  double _totalDistance = 0.0;
  // Controller to center map
  final MapController _mapController = MapController();

  bool _isLoading = true;
  String? _error;

  @override
  void initState() {
    super.initState();
    _initLocationService();
  }

  Future<void> _initLocationService() async {
    bool serviceEnabled;
    LocationPermission permission;

    // Check if location services are enabled
    serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      setState(() {
        _error = 'Location services are disabled.';
        _isLoading = false;
      });
      return;
    }

    // Check permissions
    permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _error = 'Location permissions are denied';
          _isLoading = false;
        });
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      setState(() {
        _error = 'Location permissions are permanently denied, we cannot request permissions.';
        _isLoading = false;
      });
      return;
    }

    // Start listening to location updates
    // Using high accuracy for better path tracing
    final locationSettings = LocationSettings(
      accuracy: LocationAccuracy.bestForNavigation,
      distanceFilter: 5, // Update every 5 meters
    );

    Geolocator.getPositionStream(locationSettings: locationSettings).listen(
      (Position position) {
        _updatePosition(position);
      },
      onError: (e) {
        setState(() {
          _error = 'Error getting location: $e';
        });
      },
    );

    // Get initial position
    try {
      Position position = await Geolocator.getCurrentPosition();
      _updatePosition(position);
    } catch (e) {
      // Stream will handle updates, just stop loading
      setState(() => _isLoading = false);
    }
  }

  void _updatePosition(Position position) {
    setState(() {
      LatLng newPos = LatLng(position.latitude, position.longitude);
      
      // Calculate distance if we have a previous point
      if (_currentPosition != null) {
        final Distance distance = Distance();
        _totalDistance += distance.as(LengthUnit.Meter, _currentPosition!, newPos);
      }
      
      _currentPosition = newPos;
      _route.add(newPos);
      _isLoading = false;
      _error = null;
    });

    // Auto-center (optional, can be annoying if user pans)
    _mapController.move(_currentPosition!, 17.0);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('GPS Tracker'),
      ),
      body: _isLoading
          ? Center(child: CircularProgressIndicator())
          : _error != null
              ? Center(child: Text(_error!, style: TextStyle(color: Colors.red)))
              : Stack(
                  children: [
                    FlutterMap(
                      mapController: _mapController,
                      options: MapOptions(
                        center: _currentPosition,
                        zoom: 17.0,
                      ),
                      children: [
                        TileLayer(
                          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                          userAgentPackageName: 'com.example.exercice_map_simple',
                        ),
                        // Draw the path
                        PolylineLayer(
                          polylines: [
                            Polyline(
                              points: _route,
                              strokeWidth: 4.0,
                              color: Colors.blue,
                            ),
                          ],
                        ),
                        // Current position marker
                        MarkerLayer(
                          markers: [
                            if (_currentPosition != null)
                              Marker(
                                point: _currentPosition!,
                                width: 80,
                                height: 80,
                                builder: (ctx) => Icon(
                                  Icons.navigation,
                                  color: Colors.blue,
                                  size: 40,
                                ),
                              ),
                          ],
                        ),
                      ],
                    ),
                    // Info Panel
                    Positioned(
                      bottom: 20,
                      left: 20,
                      right: 20,
                      child: Container(
                        padding: EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black26,
                              blurRadius: 10,
                            )
                          ],
                        ),
                        child: Column(
                          children: [
                            Text(
                              'Distance parcourue',
                              style: TextStyle(color: Colors.grey),
                            ),
                            Text(
                              '${_totalDistance.toStringAsFixed(1)} m',
                              style: TextStyle(
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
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
