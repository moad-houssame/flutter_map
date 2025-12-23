
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Exercise2 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Carte avec Marqueur'),
      ),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(33.5731, -7.5898),
          zoom: 13.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              Marker(
                point: LatLng(33.5731, -7.5898),  // Position du marqueur
                width: 80,
                height: 80,
                builder: (ctx) => Icon(
                  Icons.location_on,
                  color: Colors.red,
                  size: 50,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
