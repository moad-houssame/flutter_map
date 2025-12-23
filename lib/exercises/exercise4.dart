
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Exercise4 extends StatelessWidget {
  // Fonction pour afficher un message
  void showCityInfo(BuildContext context, String cityName) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Vous avez cliqué sur $cityName'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Cliquez sur les marqueurs'),
      ),
      body: FlutterMap(
        options: MapOptions(
          center: LatLng(33.5731, -7.5898),
          zoom: 8.0,
        ),
        children: [
          TileLayer(
            urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
            userAgentPackageName: 'com.example.exercice_map_simple',
          ),
          MarkerLayer(
            markers: [
              // Marqueur Casablanca
              Marker(
                point: LatLng(33.5731, -7.5898),
                width: 80,
                height: 80,
                builder: (ctx) => GestureDetector(
                  onTap: () => showCityInfo(context, 'Casablanca'),
                  child: Column(
                    children: [
                      Icon(Icons.location_on, color: Colors.red, size: 40),
                      Text('Casa', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
              ),
              // Marqueur Rabat
              Marker(
                point: LatLng(33.9716, -6.8498),
                width: 80,
                height: 80,
                builder: (ctx) => GestureDetector(
                  onTap: () => showCityInfo(context, 'Rabat'),
                  child: Column(
                    children: [
                      Icon(Icons.location_on, color: Colors.blue, size: 40),
                      Text('Rabat', style: TextStyle(fontSize: 10)),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
