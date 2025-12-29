import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/create_report_cubit.dart';

class ReportLocationSection extends StatelessWidget {
  const ReportLocationSection({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<CreateReportCubit>();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            const Text(
              'Konum',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const Spacer(),
            TextButton.icon(
              onPressed: () => cubit.pickCurrentLocation(),
              icon: Icon(
                Icons.my_location,
                color: Theme.of(context).colorScheme.secondary,
              ),
              label: Text(
                'Mevcut Konumu Kullan',
                style: TextStyle(
                  color: Theme.of(context).colorScheme.secondary,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          height: 180,
          decoration: BoxDecoration(
            color: Colors.grey.shade800,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Center(
            child: cubit.lat == null
                ? const Icon(Icons.map, color: Colors.grey, size: 40)
                : Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Icon(
                        Icons.location_on,
                        color: Colors.green,
                        size: 32,
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Lat: ${cubit.lat!.toStringAsFixed(5)}\nLng: ${cubit.lng!.toStringAsFixed(5)}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: Colors.white),
                      ),
                    ],
                  ),
          ),
        ),
      ],
    );
  }
}
