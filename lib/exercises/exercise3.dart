
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Exercise3 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('3 Villes du Maroc'),
      ),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(33.5731, -7.5898),  // Centré sur Casablanca
          zoom: 8.0,  // Zoom réduit pour voir les 3 villes
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              // Marqueur 1 : Casablanca (Rouge)
              Marker(
                point: LatLng(33.5731, -7.5898),
                width: 80,
                height: 80,
                builder: (ctx) => Column(
                  children: [
                    Icon(Icons.location_on, color: Colors.red, size: 40),
                    Text('Casa', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
              // Marqueur 2 : Rabat (Bleu)
              Marker(
                point: LatLng(33.9716, -6.8498),
                width: 80,
                height: 80,
                builder: (ctx) => Column(
                  children: [
                    Icon(Icons.location_on, color: Colors.blue, size: 40),
                    Text('Rabat', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
              // Marqueur 3 : Marrakech (Vert)
              Marker(
                point: LatLng(31.6295, -7.9811),
                width: 80,
                height: 80,
                builder: (ctx) => Column(
                  children: [
                    Icon(Icons.location_on, color: Colors.green, size: 40),
                    Text('Marrakech', style: TextStyle(fontSize: 10)),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
