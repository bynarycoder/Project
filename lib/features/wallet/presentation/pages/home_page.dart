import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../transfer/presentation/pages/transfer_page.dart';
import '../providers/wallet_provider.dart';
import '../widgets/balance_card.dart';
import '../widgets/bottom_nav_bar.dart';
import '../widgets/quick_action_grid.dart';
import '../widgets/transaction_tile.dart';
class HomePage extends ConsumerWidget {
  const HomePage({super.key});
  @override Widget build(BuildContext context, WidgetRef ref) {
    final wallet = ref.watch(walletProvider);
    void unavailable() => ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('This feature is a visual demo and is not implemented.')));
    return Scaffold(
      bottomNavigationBar: BottomNavBar(onUnavailable: unavailable),
      body: SafeArea(child: ListView(padding: const EdgeInsets.fromLTRB(18, 14, 18, 24), children: [
        Row(children: [
          const CircleAvatar(backgroundColor: Color(0xFFDCF5E9), child: Icon(Icons.person_outline, color: AppTheme.emerald)),
          const SizedBox(width: 10),
          const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Good to see you,', style: TextStyle(color: Colors.black54, fontSize: 12)), Text('Hi, Abdul 👋', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 19))])),
          IconButton(onPressed: unavailable, icon: const Icon(Icons.headset_mic_outlined), tooltip: 'Support (demo)'),
          IconButton(onPressed: unavailable, icon: const Icon(Icons.notifications_none), tooltip: 'Notifications (demo)'),
        ]),
        const SizedBox(height: 18),
        const Text('NAIRA DEMO • NOT A BANK', style: TextStyle(color: Color(0xFF006A47), letterSpacing: 1, fontWeight: FontWeight.w800, fontSize: 10)),
        const SizedBox(height: 10), BalanceCard(balanceKobo: wallet.balanceKobo),
        const SizedBox(height: 18),
        QuickActionGrid(onAction: (action) {
          if (action == 'To OPay' || action == 'To Bank') {
            Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => TransferPage(destination: action)));
          } else { unavailable(); }
        }),
        const SizedBox(height: 18),
        Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: const Color(0xFFDBF3E5), borderRadius: BorderRadius.circular(18)), child: const Row(children: [Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Your money journey starts here', style: TextStyle(fontWeight: FontWeight.w800, color: Color(0xFF075D40))), SizedBox(height: 5), Text('Explore transfers safely with demo funds.', style: TextStyle(color: Color(0xFF376650), fontSize: 12))])), Icon(Icons.savings_outlined, size: 42, color: AppTheme.emerald)])),
        const SizedBox(height: 22),
        const Row(children: [Text('Recent transactions', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800)), Spacer(), Text('DEMO', style: TextStyle(color: AppTheme.emerald, fontSize: 11, fontWeight: FontWeight.bold))]),
        const SizedBox(height: 10),
        Container(decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: wallet.transactions.isEmpty ? const Padding(padding: EdgeInsets.all(20), child: Text('No demo transactions yet.')) : Column(children: [for (final tx in wallet.transactions.take(8)) TransactionTile(transaction: tx)])),
      ])),
    );
  }
}
