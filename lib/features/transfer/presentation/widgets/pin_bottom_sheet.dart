import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// Any four digits are accepted. This is not authentication or security.
class PinBottomSheet extends StatefulWidget {
  const PinBottomSheet({super.key});
  @override State<PinBottomSheet> createState() => _PinBottomSheetState();
}
class _PinBottomSheetState extends State<PinBottomSheet> {
  final controller = TextEditingController();
  bool submitted = false;
  @override void dispose() { controller.dispose(); super.dispose(); }
  @override Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.fromLTRB(24, 24, 24, MediaQuery.viewInsetsOf(context).bottom + 24),
    child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Text('Enter demo PIN', style: TextStyle(fontSize: 21, fontWeight: FontWeight.w800)),
      const SizedBox(height: 8),
      const Text('Use any 4 digits. Never enter your real bank PIN.'),
      const SizedBox(height: 20),
      TextField(controller: controller, autofocus: true, obscureText: true, enableSuggestions: false, autocorrect: false, keyboardType: TextInputType.number, inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(4)], decoration: const InputDecoration(labelText: '4-digit demo PIN', counterText: ''),
        onChanged: (value) {
          if (value.length == 4 && !submitted) {
            submitted = true;
            // PIN is never stored or sent to any service.
            Navigator.of(context).pop(true);
          }
        }),
      const SizedBox(height: 12),
      TextButton(onPressed: () => Navigator.of(context).pop(false), child: const Text('Cancel')),
    ]),
  );
}
