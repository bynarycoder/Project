import 'package:flutter/material.dart';
class BottomNavBar extends StatelessWidget {
  const BottomNavBar({super.key, required this.onUnavailable});
  final VoidCallback onUnavailable;
  @override Widget build(BuildContext context) => NavigationBar(
    selectedIndex: 0,
    onDestinationSelected: (index) { if (index != 0) onUnavailable(); },
    destinations: const [
      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
      NavigationDestination(icon: Icon(Icons.card_giftcard_outlined), label: 'Rewards'),
      NavigationDestination(icon: Icon(Icons.account_balance_wallet_outlined), label: 'Cards'),
      NavigationDestination(icon: Icon(Icons.person_outline), label: 'Me'),
    ],
  );
}
