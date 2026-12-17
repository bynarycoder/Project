import 'package:flutter/foundation.dart';
import 'package:url_launcher/url_launcher.dart';
import '../utils/currency_formatter.dart';

/// Opens the native composer only. The recipient gets nothing until Send is tapped.
class SmsService {
  Uri composeUri({required String phone, required int amountKobo, required String reference}) {
    final message = 'DEMO ONLY - No money was transferred. Simulated credit: NGN ${formatNgnNumber(amountKobo)} from Abdul. Ref: $reference. Naira Demo (not OPay).';
    final separator = defaultTargetPlatform == TargetPlatform.iOS ? '&' : '?';
    return Uri.parse('sms:${Uri.encodeComponent(phone)}${separator}body=${Uri.encodeComponent(message)}');
  }

  Future<bool> openComposer({required String phone, required int amountKobo, required String reference}) async {
    try {
      return await launchUrl(composeUri(phone: phone, amountKobo: amountKobo, reference: reference), mode: LaunchMode.externalApplication);
    } catch (_) {
      return false;
    }
  }
}
