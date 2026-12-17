import 'package:flutter/material.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
class BalanceCard extends StatefulWidget {
  const BalanceCard({super.key, required this.balanceKobo});
  final int balanceKobo;
  @override State<BalanceCard> createState() => _BalanceCardState();
}
class _BalanceCardState extends State<BalanceCard> {
  bool visible = true;
  @override Widget build(BuildContext context) => Container(
    width: double.infinity, padding: const EdgeInsets.all(22),
    decoration: BoxDecoration(color: AppTheme.emerald, borderRadius: BorderRadius.circular(20)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Row(children: [const Icon(Icons.verified_user_outlined, color: Colors.white70, size: 19), const SizedBox(width: 8), const Text('Available demo balance', style: TextStyle(color: Colors.white)), const Spacer(), IconButton(onPressed: () => setState(() => visible = !visible), tooltip: visible ? 'Hide balance' : 'Show balance', icon: Icon(visible ? Icons.visibility_outlined : Icons.visibility_off_outlined, color: Colors.white))]),
      const SizedBox(height: 2),
      Text(visible ? formatNaira(widget.balanceKobo) : '₦ •••••••', style: const TextStyle(color: Colors.white, fontSize: 30, fontWeight: FontWeight.w800)),
      const SizedBox(height: 14),
      const Text('LOCAL DEMO • NO REAL FUNDS', style: TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
    ]),
  );
}
