import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/currency_formatter.dart';
import '../../domain/entities/transaction_entity.dart';
class TransactionTile extends StatelessWidget {
  const TransactionTile({super.key, required this.transaction});
  final TransactionEntity transaction;
  @override Widget build(BuildContext context) {
    final credit = transaction.type == TransactionType.credit;
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
      leading: CircleAvatar(backgroundColor: const Color(0xFFE8F8F1), child: Icon(credit ? Icons.south_west : Icons.north_east, color: AppTheme.emerald, size: 20)),
      title: Text(transaction.name, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
      subtitle: Text(DateFormat('dd MMM yyyy • h:mm a').format(transaction.date), style: const TextStyle(fontSize: 11)),
      trailing: Text('${credit ? '+' : '-'}${formatNaira(transaction.amountKobo)}', style: TextStyle(fontWeight: FontWeight.w700, color: credit ? const Color(0xFF008958) : AppTheme.ink)),
    );
  }
}
