// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:firebase_database/firebase_database.dart';
import 'detail_screen.dart';
import 'package:url_launcher/url_launcher.dart';

class MapScreen extends StatefulWidget {
  const MapScreen({Key? key}) : super(key: key);

  @override
  State<MapScreen> createState() => _MapScreenState();
}

class _MapScreenState extends State<MapScreen> {
  final Set<Marker> _markers = {};
  bool _isLoading = true;

  static const CameraPosition _initialCameraPosition = CameraPosition(
    target: LatLng(38.4192, 27.1287),
    zoom: 12,
  );

  @override
  void initState() {
    super.initState();
    fetchMarkers();
  }

  Future<BitmapDescriptor> getCustomIcon(String type) async {
    if (type == "Sıcak Yemek") {
      return await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(24, 24)),
        'lib/assets/icons/food.png',
      );
    } else if (type == "Çorba") {
      return await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(50, 50)),
        'lib/assets/icons/soup.png',
      );
    } else {
      return await BitmapDescriptor.fromAssetImage(
        const ImageConfiguration(size: Size(24, 24)),
        'lib/assets/icons/help.png',
      );
    }
  }

  Future<void> fetchMarkers() async {
    final databaseRef = FirebaseDatabase.instance.ref('support_points');
    final snapshot = await databaseRef.get();

    if (snapshot.exists) {
      final Map<String, dynamic> grouped = Map<String, dynamic>.from(snapshot.value as Map);

      for (final group in grouped.values) {
        final List<dynamic> points = List<dynamic>.from(group);

        for (var point in points) {
          if (point != null) {
            final marker = Marker(
              markerId: MarkerId(point['id'].toString()),
              position: LatLng(point['latitude'], point['longitude']),
              icon: await getCustomIcon(point['type']),
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  backgroundColor: const Color(0xFFFFD2A6),
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
                  ),
                  builder: (context) {
                    return Container(
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            point['name'],
                            style: const TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "${point['type']} • 🕒 ${point['service_hours'] ?? '—'}",
                            style: const TextStyle(
                              fontSize: 16,
                              color: Colors.deepOrange,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "📅 ${point['service_days'] ?? '—'}",
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.brown,
                            ),
                          ),
                          const SizedBox(height: 20),
                          Row(
                            children: [
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () {
                                    Navigator.pop(context);
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => DetailScreen(
                                          name: point['name'],
                                          description: point['description'],
                                          type: point['type'],
                                          serviceHours: point['service_hours'],
                                          serviceDays: point['service_days'],
                                        ),
                                      ),
                                    );
                                  },
                                  icon: const Icon(Icons.info_outline),
                                  label: const Text("Detayları Gör"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: const Color(0xFFFF7A00),
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: ElevatedButton.icon(
                                  onPressed: () async {
                                    final Uri url = Uri.parse(
                                      'https://www.google.com/maps/search/?api=1&query=${Uri.encodeComponent(point['name'])}',
                                    );
                                    if (await canLaunchUrl(url)) {
                                      await launchUrl(url);
                                    }
                                  },
                                  icon: const Icon(Icons.directions),
                                  label: const Text("Yol Tarifi"),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.deepOrange,
                                    foregroundColor: Colors.white,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(30),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                );
              },
            );

            await Future.delayed(const Duration(milliseconds: 100));
            _markers.add(marker);
            setState(() {});
          }
        }
      }
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFFD2A6),
      appBar: AppBar(
        backgroundColor: const Color(0xFFFF7A00),
        title: const Text('Destek Noktaları Haritası'),
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
              padding: const EdgeInsets.all(16.0),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black26,
                        blurRadius: 10,
                        offset: Offset(0, 5),
                      ),
                    ],
                  ),
                  child: GoogleMap(
                    initialCameraPosition: _initialCameraPosition,
                    markers: _markers,
                    myLocationEnabled: true,
                    myLocationButtonEnabled: true,
                    onMapCreated: (GoogleMapController controller) {
                    },
                  ),
                ),
              ),
            ),
    );
  }
}
