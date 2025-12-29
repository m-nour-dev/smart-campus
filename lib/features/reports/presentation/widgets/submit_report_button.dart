import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../manager/create_report_cubit.dart';
import '../manager/create_report_state.dart';

class SubmitReportButton extends StatelessWidget {
  const SubmitReportButton({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReportCubit, CreateReportState>(
      builder: (context, state) {
        final cubit = context.read<CreateReportCubit>();
        final isLoading = state is CreateReportLoading;

        final isBroadcast = cubit.isBroadcast;

        return SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: isLoading
                ? null
                : () {
                    if (cubit.titleController.text.trim().isEmpty ||
                        cubit.descriptionController.text.trim().isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Lütfen tüm alanları doldurun'),
                          backgroundColor: Colors.red,
                        ),
                      );
                      return;
                    }

                    cubit.submitReport();
                  },
            icon: isLoading
                ? const SizedBox(
                    width: 20,
                    height: 20,
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      color: Colors.white,
                    ),
                  )
                : Icon(isBroadcast ? Icons.campaign : Icons.arrow_forward),
            label: Text(
              isLoading
                  ? 'Gönderiliyor...'
                  : isBroadcast
                      ? 'Tüm Kullanıcılara Gönder'
                      : 'Bildirimi Gönder',
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: isBroadcast
                  ? const Color(0xFFE53935) 
                  : const Color(0xFF2F80ED), 
              disabledBackgroundColor: (isBroadcast
                      ? const Color(0xFFE53935)
                      : const Color(0xFF2F80ED))
                  .withOpacity(0.6),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
          ),
        );
      },
    );
  }
}