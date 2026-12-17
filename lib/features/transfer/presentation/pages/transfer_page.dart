import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/services/notification_service.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../../wallet/presentation/providers/wallet_provider.dart';
import '../widgets/pin_bottom_sheet.dart';
import 'receipt_page.dart';

class TransferPage extends ConsumerStatefulWidget {
  const TransferPage({super.key, required this.destination});
  final String destination;
  @override ConsumerState<TransferPage> createState() => _TransferPageState();
}
class _TransferPageState extends ConsumerState<TransferPage> {
  final form = GlobalKey<FormState>();
  final name = TextEditingController();
  final phone = TextEditingController();
  final amount = TextEditingController();
  final narration = TextEditingController();
  bool busy = false;
  @override void dispose() { name.dispose(); phone.dispose(); amount.dispose(); narration.dispose(); super.dispose(); }

  Future<void> submit() async {
    if (busy || !(form.currentState?.validate() ?? false)) return;
    final amountKobo = parseNairaToKobo(amount.text)!;
    // A synchronous gate also blocks repeat taps while the modal is opening.
    setState(() => busy = true);
    final confirmed = await showModalBottomSheet<bool>(context: context, isScrollControlled: true, useSafeArea: true, builder: (_) => const PinBottomSheet());
    if (!mounted) return;
    if (confirmed != true) { setState(() => busy = false); return; }
    try {
      // Commit once before optional side effects. A failed SMS must not re-debit.
      final tx = ref.read(walletProvider.notifier).send(name: name.text, phone: phone.text, amountKobo: amountKobo, narration: narration.text, destination: widget.destination);
      String? notice;
      try {
        final allowed = await NotificationService.instance.requestPermission();
        if (allowed) {
          await NotificationService.instance.showDebit(id: tx.date.millisecondsSinceEpoch.remainder(2147483647), body: '${formatNaira(tx.amountKobo)} simulated transfer to ${tx.name}. No real funds moved.');
        } else {
          notice = 'Notifications are off. The demo transfer was still recorded.';
        }
      } catch (_) {
        notice = 'Notification unavailable. The demo transfer was still recorded.';
      }
      if (!mounted) return;
      // Open receipt first, then the external SMS composer. Returning from SMS
      // always reveals the already-committed receipt, even if SMS launch fails.
      Navigator.of(context).pushReplacement(MaterialPageRoute<void>(builder: (_) => ReceiptPage(transaction: tx, notice: notice)));
    } on FormatException catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
      setState(() => busy = false);
    } on StateError catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(error.message)));
      setState(() => busy = false);
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Could not complete the demo transfer.')));
      setState(() => busy = false);
    }
  }
  @override Widget build(BuildContext context) {
    final wallet = ref.watch(walletProvider);
    return Scaffold(appBar: AppBar(title: Text(widget.destination)),
      body: SafeArea(child: Form(key: form, child: ListView(padding: const EdgeInsets.all(20), children: [
        const Text('Send money', style: TextStyle(fontWeight: FontWeight.w800, fontSize: 24)),
        const SizedBox(height: 6),
        Text('Demo balance: ${formatNaira(wallet.balanceKobo)}'),
        const SizedBox(height: 8),
        const Text('Simulation only. No real money moves. An SMS draft may be opened for your review.', style: TextStyle(color: Colors.black54, fontSize: 12)),
        const SizedBox(height: 24),
        TextFormField(controller: name, maxLength: 80, textCapitalization: TextCapitalization.words, decoration: const InputDecoration(labelText: 'Recipient name', counterText: ''), validator: (v) => v == null || v.trim().isEmpty ? 'Enter recipient name' : null),
        const SizedBox(height: 14),
        TextFormField(controller: phone, keyboardType: TextInputType.phone, maxLength: 11, inputFormatters: [FilteringTextInputFormatter.digitsOnly], decoration: const InputDecoration(labelText: 'Nigerian mobile number', hintText: '08012345678', counterText: ''), validator: (v) => RegExp(r'^0[789][01]\d{8}$').hasMatch(v ?? '') ? null : 'Enter an 11-digit Nigerian mobile number'),
        const SizedBox(height: 14),
        TextFormField(controller: amount, keyboardType: const TextInputType.numberWithOptions(decimal: true), decoration: const InputDecoration(labelText: 'Amount', prefixText: '₦ '), validator: (v) { final kobo = parseNairaToKobo(v ?? ''); if (kobo == null || kobo <= 0) return 'Enter a valid amount greater than zero'; if (kobo > wallet.balanceKobo) return 'Insufficient demo balance'; return null; }),
        const SizedBox(height: 14),
        TextFormField(controller: narration, maxLength: 100, decoration: const InputDecoration(labelText: 'Narration (optional)', counterText: '')),
        const SizedBox(height: 26),
        FilledButton(onPressed: busy ? null : submit, child: Text(busy ? 'Please wait…' : 'Next')),
      ]))),
    );
  }
}
