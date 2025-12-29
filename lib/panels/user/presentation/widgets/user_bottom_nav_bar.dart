import 'package:flutter/material.dart';

class UserBottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const UserBottomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      color: Colors.grey.shade900,
      child: SizedBox(
        height: 60,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _item(Icons.home, 0),
            _item(Icons.map, 1),
            const SizedBox(width: 40), 
            _item(Icons.notifications, 2),
            _item(Icons.person, 3),
          ],
        ),
      ),
    );
  }

  Widget _item(IconData icon, int index) {
    return IconButton(
      icon: Icon(
        icon,
        color: currentIndex == index
            ? Colors.blue
            : Colors.grey,
      ),
      onPressed: () => onTap(index),
    );
  }
}
