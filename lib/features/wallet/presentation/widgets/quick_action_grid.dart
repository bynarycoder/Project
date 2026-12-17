import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
class QuickActionGrid extends StatelessWidget {
  const QuickActionGrid({super.key, required this.onAction});
  final void Function(String) onAction;
  static const items = <(String, IconData)>[
    ('To OPay', Icons.account_balance_wallet_outlined), ('To Bank', Icons.account_balance_outlined),
    ('Airtime', Icons.phone_android_outlined), ('Data', Icons.wifi),
    ('Betting', Icons.sports_soccer_outlined), ('Electricity', Icons.lightbulb_outline),
  ];
  @override Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.fromLTRB(12, 18, 12, 10),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)),
    child: GridView.count(
      shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 3, childAspectRatio: 1.22,
      children: [for (final item in items) InkWell(
        borderRadius: BorderRadius.circular(12), onTap: () => onAction(item.$1),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
          CircleAvatar(radius: 23, backgroundColor: const Color(0xFFE8F8F1), child: Icon(item.$2, color: AppTheme.emerald)),
          const SizedBox(height: 7), Text(item.$1, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
        ]),
      )],
    ),
  );
}
