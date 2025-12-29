import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/report_model.dart';

class ReportService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<ReportModel>> getReportsStream() {
    return _firestore
        .collection('reports')
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map(
          (snapshot) => snapshot.docs.map((doc) {
            final data = doc.data();
            return ReportModel.fromMap({
              ...data,
              'id': doc.id, 
            });
          }).toList(),
        );
  }

  Future<void> createReport(ReportModel report) async {
    await _firestore.collection('reports').doc(report.id).set(report.toMap());
  }

  Future<void> updateReportStatus(String reportId, String newStatus) async {
    await FirebaseFirestore.instance.collection('reports').doc(reportId).update(
      {'status': newStatus},
    );
  }
}
