import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:smart_campus/features/reports/data/models/report_model.dart';
import 'package:smart_campus/features/reports/presentation/pages/report_details_page.dart';

class MapPage extends StatefulWidget {
  final double? focusLat;
  final double? focusLng;

  const MapPage({super.key, this.focusLat, this.focusLng});

  @override
  State<MapPage> createState() => _MapPageState();
}

class _MapPageState extends State<MapPage> {
  GoogleMapController? _controller;
  Map<String, dynamic>? selectedReport;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Harita"),
        backgroundColor: Colors.black,
      ),
      body: StreamBuilder(
        stream:
            FirebaseFirestore.instance.collection('reports').snapshots(),
        builder: (context, snapshot) {
          if (!snapshot.hasData) {
            return const Center(child: CircularProgressIndicator());
          }

          final docs = snapshot.data!.docs;

          final reportsWithLocation = docs.where((doc) {
            final data = doc.data();
            return data['lat'] != null && data['lng'] != null;
          }).toList();

          if (reportsWithLocation.isEmpty) {
            return const Center(child: Text("لا يوجد مواقع لعرضها"));
          }

          final markers = reportsWithLocation.map((doc) {
            final data = doc.data();

            final lat = (data['lat'] as num).toDouble();
            final lng = (data['lng'] as num).toDouble();

            return Marker(
              markerId: MarkerId(doc.id),
              position: LatLng(lat, lng),
              onTap: () {
                setState(() {
                  selectedReport = data;
                });
              },
            );
          }).toSet();

          return Stack(
            children: [
              GoogleMap(
                initialCameraPosition: CameraPosition(
                  target: widget.focusLat != null
                      ? LatLng(widget.focusLat!, widget.focusLng!)
                      : LatLng(
                          (reportsWithLocation.first['lat'] as num).toDouble(),
                          (reportsWithLocation.first['lng'] as num).toDouble(),
                        ),
                  zoom: 15,
                ),
                markers: markers,
                myLocationEnabled: true,
                zoomControlsEnabled: false,
                onMapCreated: (c) => _controller = c,
              ),

              if (selectedReport != null)
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 20,
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(20),
                    ),
                     child: Row(
  children: [
    Container(
      width: 48,
      height: 48,
      decoration: BoxDecoration(
        color: Colors.red.withOpacity(0.15),
        shape: BoxShape.circle,
      ),
      child: const Icon(
        Icons.warning_rounded,
        color: Colors.red,
      ),
    ),

    const SizedBox(width: 12),

    Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            selectedReport!['title'],
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 15,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            selectedReport!['description'],
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 13,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
        ],
      ),
    ),

    const SizedBox(width: 10),

    ElevatedButton(
      onPressed: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ReportDetailsPage(
              report: ReportModel.fromMap({
                ...selectedReport!,
                'id': selectedReport!['id'] ?? '',
              }),
            ),
          ),
        );
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.blue,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: const Text("Detay"),
    ),
  ],
),

                  ),
                )
            ],
          );
        },
      ),
    );
  }
}
