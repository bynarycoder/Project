import 'transaction_entity.dart';
class WalletEntity {
  WalletEntity({required this.balanceKobo, required List<TransactionEntity> transactions}) : transactions = List.unmodifiable(transactions);
  final int balanceKobo;
  final List<TransactionEntity> transactions;
}
