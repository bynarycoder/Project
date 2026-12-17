import '../entities/wallet_entity.dart';
import '../entities/transaction_entity.dart';
abstract interface class WalletRepository {
  WalletEntity getWallet();
  TransactionEntity sendMoney({required String name, required String phone, required int amountKobo, required String narration, required String destination});
}
