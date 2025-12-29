import 'package:flutter/material.dart';

class UserFilterChips extends StatelessWidget {
  const UserFilterChips({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _chip('Tümü', true),
          _chip('Tür Filtresi', false),
          _chip('Açık Olanlar', false),
        ],
      ),
    );
  }

  Widget _chip(String label, bool active) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        decoration: BoxDecoration(
          color: active ? Colors.blue : Colors.grey.shade800,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          label,
          style: TextStyle(
            color: active ? Colors.white : Colors.grey.shade300,
          ),
        ),
      ),
    );
  }
}
