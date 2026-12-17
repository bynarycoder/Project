import '../../domain/entities/transaction_entity.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../datasources/wallet_local_datasource.dart';
class WalletRepositoryImpl implements WalletRepository {
  WalletRepositoryImpl(this.source);
  final WalletLocalDataSource source;
  @override WalletEntity getWallet() => source.snapshot();
  @override TransactionEntity sendMoney({required String name, required String phone, required int amountKobo, required String narration, required String destination}) => source.debit(name: name, phone: phone, amountKobo: amountKobo, narration: narration, destination: destination);
}
