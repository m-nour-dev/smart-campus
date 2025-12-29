import 'package:flutter/material.dart';
import 'package:smart_campus/features/map/presentation/pages/map_page.dart';
import '../../data/models/report_model.dart';

class ReportDetailsPage extends StatelessWidget {
  final ReportModel report;

  const ReportDetailsPage({
    super.key,
    required this.report,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Bildirim Detayı"),
        backgroundColor: Colors.black,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.red.withOpacity(0.15),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                report.status,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),

            const SizedBox(height: 16),

            /// Title
            Text(
              report.title,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),

            const SizedBox(height: 8),

            /// Category
            Text(
              report.category,
              style: const TextStyle(color: Colors.grey),
            ),

            const SizedBox(height: 20),

            /// Description
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                report.description,
                style: const TextStyle(fontSize: 15),
              ),
            ),

            const SizedBox(height: 20),

            /// Time
            Row(
              children: [
                const Icon(Icons.access_time, size: 18),
                const SizedBox(width: 8),
                Text(report.createdAtFormatted),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Fotoğraflar",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            SizedBox(
              height: 120,
              child: report.images.isEmpty
                  ? const Center(child: Text("Fotoğraf yok"))
                  : ListView.separated(
                      scrollDirection: Axis.horizontal,
                      itemBuilder: (_, i) => ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: Image.network(
                          report.images[i],
                          width: 160,
                          fit: BoxFit.cover,
                        ),
                      ),
                      separatorBuilder: (_, __) => const SizedBox(width: 10),
                      itemCount: report.images.length,
                    ),
            ),

            const SizedBox(height: 30),

            ElevatedButton.icon(
  onPressed: () {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => MapPage(
          focusLat: report.lat,
          focusLng: report.lng,
        ),
      ),
    );
  },
  icon: const Icon(Icons.map),
  label: const Text("Haritada Göster"),
  style: ElevatedButton.styleFrom(
    minimumSize: const Size(double.infinity, 48),
    backgroundColor: Colors.blue,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(12),
    ),
  ),
),

          ],
        ),
      ),
    );
  }
}
