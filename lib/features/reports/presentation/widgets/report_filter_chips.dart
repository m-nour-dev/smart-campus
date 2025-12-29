import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../manager/reports_cubit.dart';

class ReportFilterChips extends StatelessWidget {
  const ReportFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    final cubit = context.watch<ReportsCubit>();

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip(
            title: "Tümü",
            active: cubit.currentFilter == ReportFilter.all,
            onTap: () => cubit.changeFilter(ReportFilter.all),
          ),
          _chip(
            title: "Açık",
            active: cubit.currentFilter == ReportFilter.open,
            onTap: () => cubit.changeFilter(ReportFilter.open),
          ),
          _chip(
            title: "İşleniyor",
            active: cubit.currentFilter == ReportFilter.processing,
            onTap: () => cubit.changeFilter(ReportFilter.processing),
          ),
          _chip(
            title: "Kapalı",
            active: cubit.currentFilter == ReportFilter.closed,
            onTap: () => cubit.changeFilter(ReportFilter.closed),
          ),

          const SizedBox(width: 8),

          _categoryDropdown(context),
        ],
      ),
    );
  }

  Widget _chip({
    required String title,
    required bool active,
    required VoidCallback onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: active ? Colors.blue : Colors.grey.shade800,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            title,
            style: TextStyle(
              color: active ? Colors.white : Colors.grey.shade300,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ),
    );
  }

  /// 🔹 Category Dropdown
  Widget _categoryDropdown(BuildContext context) {
    final cubit = context.watch<ReportsCubit>();

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.grey.shade800,
        borderRadius: BorderRadius.circular(20),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: cubit.selectedCategory,
          hint: const Text("Kategori", style: TextStyle(color: Colors.white70)),
          dropdownColor: Colors.grey.shade900,
          icon: const Icon(Icons.arrow_drop_down, color: Colors.white),
          items: const [
            DropdownMenuItem(value: null, child: Text("Tür")),
            DropdownMenuItem(value: "Sağlık", child: Text("Sağlık")),
            DropdownMenuItem(value: "Güvenlik", child: Text("Güvenlik")),
            DropdownMenuItem(value: "Teknik", child: Text("Teknik")),
            DropdownMenuItem(value: "Çevre", child: Text("Çevre")),
            DropdownMenuItem(value: "Kayıp", child: Text("Kayıp")),
          ],
          onChanged: (value) {
            context.read<ReportsCubit>().changeCategory(value);
          },
        ),
      ),
    );
  }
}
