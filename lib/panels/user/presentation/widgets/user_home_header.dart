import 'package:flutter/material.dart';

class UserHomeHeader extends StatelessWidget {
  final String role; // user | admin

  const UserHomeHeader({
    super.key,
    required this.role,
  });

  bool get isAdmin => role == 'admin';

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'AKILLI KAMPÜS',
              style: const TextStyle(
                color: Colors.blue,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              isAdmin ? 'Admin Paneli' : 'Bildirim Akışı',
              style: const TextStyle(
                fontSize: 26,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ],
        ),

        CircleAvatar(
          backgroundColor: Colors.grey.shade800,
          child: Icon(
            isAdmin ? Icons.admin_panel_settings : Icons.notifications,
            color: Colors.white,
          ),
        ),
      ],
    );
  }
}