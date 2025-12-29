import 'package:flutter/material.dart';

class AdminBroadcastBanner extends StatelessWidget {
  final VoidCallback onTap;

  const AdminBroadcastBanner({
    super.key,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              const Color(0xFF2B0F10),
              const Color(0xFF141A22),
            ],
          ),
          border: Border.all(color: Colors.white12),
          boxShadow: [
            BoxShadow(
              color: Colors.redAccent.withOpacity(0.18),
              blurRadius: 24,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Row(
          children: [
            const Icon(Icons.campaign, color: Colors.redAccent, size: 22),
            const SizedBox(width: 12),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    "YAYIN MODU",
                    style: TextStyle(
                      color: Colors.redAccent,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Acil Durum Yayını",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Bu bildirim kampüs genelindeki tüm kayıtlı cihazlara anında iletilecektir.",
                    style: TextStyle(color: Colors.white60, height: 1.2),
                  ),
                ],
              ),
            ),

            const SizedBox(width: 12),

            Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.redAccent.withOpacity(0.16),
                border: Border.all(color: Colors.redAccent.withOpacity(0.35)),
              ),
              child: const Icon(Icons.power_settings_new,
                  color: Colors.redAccent),
            ),
          ],
        ),
      ),
    );
  }
}