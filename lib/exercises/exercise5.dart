
import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';

class Exercise5 extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Marqueur Custom'),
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
                point: LatLng(33.5731, -7.5898),
                width: 120,
                height: 120,
                builder: (ctx) => Column(
                  children: [
                    // Bulle personnalisée
                    Container(
                      padding: EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 4,
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          Icon(Icons.mosque, color: Colors.orange, size: 30),
                          SizedBox(height: 4),
                          Text(
                            'Hassan II',
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // Flèche pointant vers le bas
                    Icon(
                      Icons.arrow_drop_down,
                      color: Colors.white,
                      size: 30,
                    ),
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
