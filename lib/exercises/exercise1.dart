
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Exercise1 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Ma Première Carte'),
      ),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(33.5731, -7.5898),  // Casablanca
          zoom: 13.0,
        ),
        children: [
          TileLayer(
             urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
             userAgentPackageName: 'com.example.exercice_map_simple',
          ),
        ],
      ),
    );
  }
}
