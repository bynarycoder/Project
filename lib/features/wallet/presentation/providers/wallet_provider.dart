import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../data/datasources/wallet_local_datasource.dart';
import '../../data/repositories/wallet_repository_impl.dart';
import '../../domain/entities/wallet_entity.dart';
import '../../domain/entities/transaction_entity.dart';
import '../../domain/repositories/wallet_repository.dart';
import '../../domain/usecases/get_wallet_usecase.dart';
import '../../domain/usecases/send_money_usecase.dart';

final walletRepositoryProvider = Provider<WalletRepository>((ref) => WalletRepositoryImpl(WalletLocalDataSource()));
final walletProvider = StateNotifierProvider<WalletNotifier, WalletEntity>((ref) => WalletNotifier(ref.watch(walletRepositoryProvider)));

/// UI -> notifier -> use case -> repository -> local data source; then refresh UI.
class WalletNotifier extends StateNotifier<WalletEntity> {
  WalletNotifier(this._repository) : super(GetWalletUseCase(_repository)());
  final WalletRepository _repository;
  TransactionEntity send({required String name, required String phone, required int amountKobo, required String narration, required String destination}) {
    final transaction = SendMoneyUseCase(_repository)(name: name, phone: phone, amountKobo: amountKobo, narration: narration, destination: destination);
    state = GetWalletUseCase(_repository)();
    return transaction;
  }
}
