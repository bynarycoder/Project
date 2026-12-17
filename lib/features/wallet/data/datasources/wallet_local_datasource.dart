import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/wallet_entity.dart';
import '../models/transaction_model.dart';

/// Single source of truth in memory; restarting the process resets all data.
class WalletLocalDataSource {
  int _balance = 12545000; // ₦125,450.00, stored as kobo.
  int _sequence = 0;
  final List<TransactionEntity> _transactions = [
    TransactionModel(id: 'sample-1', reference: 'DEMO-SAMPLE01', date: DateTime(2026, 1, 18, 10, 24), name: 'Chinwe Okafor', phone: '', amountKobo: 1500000, type: TransactionType.credit, narration: 'Sample credit'),
    TransactionModel(id: 'sample-2', reference: 'DEMO-SAMPLE02', date: DateTime(2026, 1, 17, 15, 12), name: 'Airtime purchase', phone: '', amountKobo: 200000, type: TransactionType.debit, narration: 'Sample airtime'),
  ];
  WalletEntity snapshot() => WalletEntity(balanceKobo: _balance, transactions: _transactions);
  TransactionEntity debit({required String name, required String phone, required int amountKobo, required String narration, required String destination}) {
    if (amountKobo <= 0) throw const FormatException('Amount must be positive.');
    if (amountKobo > _balance) throw StateError('Insufficient demo balance.');
    final now = DateTime.now();
    // Timestamp plus an in-process counter avoids duplicate rapid references.
    final reference = 'DEMO-OP${now.microsecondsSinceEpoch}-${_sequence++}';
    final tx = TransactionModel(id: reference, reference: reference, date: now, name: name, phone: phone, amountKobo: amountKobo, type: TransactionType.debit, narration: narration, destination: destination);
    _balance -= amountKobo;
    _transactions.insert(0, tx);
    return tx;
  }
}
