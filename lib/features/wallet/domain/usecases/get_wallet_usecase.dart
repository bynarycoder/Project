import '../entities/wallet_entity.dart';
import '../repositories/wallet_repository.dart';
class GetWalletUseCase {
  const GetWalletUseCase(this.repository);
  final WalletRepository repository;
  WalletEntity call() => repository.getWallet();
}
