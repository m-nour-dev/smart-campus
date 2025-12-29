import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager/reports_cubit.dart';
import 'report_card.dart';

class ReportList extends StatelessWidget {
  const ReportList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ReportsCubit, ReportsState>(
      builder: (context, state) {
        if (state is ReportsLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state is ReportsLoaded) {
          if (state.reports.isEmpty) {
            return const Center(child: Text('Henüz rapor yok'));
          }

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: state.reports.length,
            itemBuilder: (context, index) {
              return ReportCard(report: state.reports[index]);
            },
          );
        }

        if (state is ReportsError) {
          return Center(child: Text(state.message));
        }

        return const SizedBox();
      },
    );
  }
}
