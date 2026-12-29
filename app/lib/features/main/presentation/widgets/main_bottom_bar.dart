import 'package:domain/domain.dart';
import 'package:flutter/material.dart';

class MainBottomBar extends StatelessWidget {
  const MainBottomBar({required this.currentIndex, required this.onTap, super.key});

  final int currentIndex;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return BottomNavigationBar(
      currentIndex: currentIndex,
      onTap: onTap,
      showSelectedLabels: true,
      showUnselectedLabels: true,
      type: BottomNavigationBarType.fixed,
      items: BottomTab.values
          .map(
            (tab) => BottomNavigationBarItem(
              label: tab.title,
              icon: tab.icon,
              activeIcon: tab.activeIcon,
            ),
          )
          .toList(growable: false),
    );
  }
}
