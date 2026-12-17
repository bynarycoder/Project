import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/services/sms_service.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../wallet/domain/entities/transaction_entity.dart';
class ReceiptPage extends StatefulWidget {
  const ReceiptPage({super.key, required this.transaction, this.notice});
  final TransactionEntity transaction;
  final String? notice;
  @override State<ReceiptPage> createState() => _ReceiptPageState();
}
class _ReceiptPageState extends State<ReceiptPage> {
  bool launching = false;
  @override
  void initState() {
    super.initState();
    // The receipt already exists when the native composer appears or fails.
    WidgetsBinding.instance.addPostFrameCallback((_) { if (mounted) openSms(); });
  }
  Future<void> openSms() async {
    if (launching) return;
    setState(() => launching = true);
    final tx = widget.transaction;
    final ok = await SmsService().openComposer(phone: tx.phone, amountKobo: tx.amountKobo, reference: tx.reference);
    if (!mounted) return;
    setState(() => launching = false);
    if (!ok) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not open an SMS app. Install or enable one and try again.')));
  }
  @override Widget build(BuildContext context) {
    final tx = widget.transaction;
    return Scaffold(appBar: AppBar(title: const Text('Demo receipt')),
      body: SafeArea(child: ListView(padding: const EdgeInsets.all(22), children: [
        const SizedBox(height: 10), const CircleAvatar(radius: 34, backgroundColor: Color(0xFFDDF6E9), child: Icon(Icons.check, size: 38, color: AppTheme.emerald)),
        const SizedBox(height: 16), const Center(child: Text('Simulation complete', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 21))),
        const SizedBox(height: 6), const Center(child: Text('No real money was transferred.', style: TextStyle(color: Colors.black54))),
        const SizedBox(height: 16), Center(child: Text(formatNaira(tx.amountKobo), style: const TextStyle(fontSize: 30, fontWeight: FontWeight.w800))),
        const SizedBox(height: 22),
        Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(18)), child: Column(children: [
          _line('Recipient', tx.name), _line('Phone', tx.phone), _line('Transfer type', tx.destination),
          _line('Date & time', DateFormat('dd MMM yyyy, h:mm a').format(tx.date)), _line('Reference', tx.reference),
          if (tx.narration.isNotEmpty) _line('Narration', tx.narration), _line('Status', 'SIMULATED'),
        ])),
        if (widget.notice != null) Padding(padding: const EdgeInsets.only(top: 14), child: Text(widget.notice!, style: const TextStyle(color: Color(0xFF9A5200)))),
        const SizedBox(height: 24),
        FilledButton.icon(onPressed: launching ? null : openSms, icon: const Icon(Icons.sms_outlined), label: Text(launching ? 'Opening…' : 'Send SMS receipt')),
        const SizedBox(height: 8), const Text('Opens your SMS app. Review the demo message before sending; standard SMS charges may apply.', textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.black54)),
        const SizedBox(height: 10), OutlinedButton(onPressed: () => Navigator.of(context).popUntil((route) => route.isFirst), child: const Text('Done')),
      ])),
    );
  }
  Widget _line(String label, String value) => Padding(padding: const EdgeInsets.symmetric(vertical: 9), child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(child: Text(label, style: const TextStyle(color: Colors.black54))), const SizedBox(width: 12), Flexible(flex: 2, child: Text(value, textAlign: TextAlign.right, style: const TextStyle(fontWeight: FontWeight.w600)))]));
}
