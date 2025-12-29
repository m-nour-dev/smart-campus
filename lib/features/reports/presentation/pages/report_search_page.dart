import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smart_campus/features/reports/presentation/manager/reports_cubit.dart';
import 'package:smart_campus/features/reports/presentation/widgets/report_card.dart';

class ReportSearchPage extends StatefulWidget {
  final String initialQuery;

  const ReportSearchPage({
    super.key,
    required this.initialQuery,
  });

  @override
  State<ReportSearchPage> createState() => _ReportSearchPageState();
}

class _ReportSearchPageState extends State<ReportSearchPage> {
  late String query;

  @override
  void initState() {
    super.initState();
    query = widget.initialQuery;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Arama Sonuçları")),
      body: BlocBuilder<ReportsCubit, ReportsState>(
        builder: (context, state) {
          if (state is ReportsLoaded) {
            final results = state.reports.where((report) {
              final text =
                  '${report.title} ${report.description}'.toLowerCase();
              return text.contains(query.toLowerCase());
            }).toList();

            if (results.isEmpty) {
              return const Center(
                child: Text(
                  "Sonuç bulunamadı",
                  style: TextStyle(color: Colors.grey),
                ),
              );
            }

            return ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: results.length,
              itemBuilder: (context, index) {
                return ReportCard(report: results[index]);
              },
            );
          }

          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }
}
