import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/create_report_cubit.dart';
import '../manager/create_report_state.dart';

class ReportCategoryField extends StatelessWidget {
  const ReportCategoryField({super.key});

  static const categories = [
    'Sağlık',
    'Güvenlik',
    'Çevre',
    'Kayıp-Buluntu',
    'Teknik Arıza',
  ];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CreateReportCubit, CreateReportState>(
      builder: (context, state) {
        final cubit = context.read<CreateReportCubit>();

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bildirim Türü',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: Colors.grey.shade800),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: cubit.selectedCategory,
                  isExpanded: true,
                  dropdownColor: Colors.grey.shade900,
                  icon: const Icon(
                    Icons.keyboard_arrow_down,
                    color: Colors.grey,
                  ),
                  items: categories
                      .map(
                        (e) => DropdownMenuItem<String>(
                          value: e,
                          child: Text(
                            e,
                            style: const TextStyle(color: Colors.white),
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      cubit.changeCategory(value);
                    }
                  },
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
